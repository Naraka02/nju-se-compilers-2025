import os
import subprocess

def run_tests(test_folder):
    test_files = [f for f in os.listdir(test_folder) if f.endswith('.sy')]

    for test_file in test_files:
        test_path = os.path.join(test_folder, test_file)
        expected_output_path = test_path.replace('.sy', '.out')
        print(f"Running test: {test_path}")

        result = subprocess.run(['make', 'run', f'FILEPATH={test_path}', '-s'], capture_output=True, text=True)
        output_path = test_path.replace('.sy', '.tmp')
        with open(output_path, 'w') as output_file:
            output_file.write(result.stderr)

        output_path = "<(awk -F':' '{print $1}' " + output_path + ")"
        expected_output_path = "<(awk -F':' '{print $1}' " + expected_output_path + ")"
        diff_command = f"diff {output_path} {expected_output_path} -b"
        diff_result = subprocess.run(diff_command, capture_output=True, text=True)
        if diff_result.stdout:
            print(f"Test {test_file} failed. Differences:")
            print(diff_result.stdout)
        else:
            print(f"Test {test_file} passed.")
        os.remove(output_path)

test_folder = "./tests/semantic"
run_tests(test_folder)