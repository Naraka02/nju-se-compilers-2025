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
            output_file.write(result.stdout)

        diff_result = subprocess.run(['colordiff', output_path, expected_output_path, '-b'], capture_output=True, text=True)

        if diff_result.stdout:
            print(f"Test {test_file} failed. Differences:")
            print(diff_result.stdout)
        else:
            print(f"Test {test_file} passed.")

        os.remove(output_path)

if __name__ == "__main__":
    test_folder = "./tests"
    run_tests(test_folder)