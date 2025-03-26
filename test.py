import os
import subprocess
import difflib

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

        with open(output_path, 'r') as output_file:
            output_lines = output_file.readlines().strip()
        with open(expected_output_path, 'r') as expected_file:
            expected_lines = expected_file.readlines().strip()

        diff = difflib.unified_diff(output_lines, expected_lines, fromfile='output', tofile='expected')
        diff_result = ''.join(diff)

        if diff_result:
            print(f"Test {test_file} failed. Differences:")
            print(diff_result)
        else:
            print(f"Test {test_file} passed.")
        os.remove(output_path)

test_folder = "./tests/semantic"
run_tests(test_folder)