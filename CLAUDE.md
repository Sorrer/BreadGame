# Claude Development Guidelines

## Testing Requirements

When generating or modifying code in this Unity project, you must do the following WITH A TASK AGENT:

1. **Run the Unity tests** after making code changes run the following with a **30 minute command timeout** since it takes multiple minutes to run:
   ```bash
   ./Tools/run-unity-tests.sh
   ```

2. **Read and analyze the test output** to:
   - Check if all tests pass
   - Identify any failing tests
   - Understand error messages and stack traces
   - Determine what needs to be fixed

3. **Outside of the task agent - fix any broken tests or functionality** before considering the task complete. 


## Important Notes

- Always verify your code changes don't break existing functionality
- Test results should guide your debugging process
- If tests fail, analyze the output carefully to understand the root cause

## Progress Tracking and Design Documentation

When working on tasks in this project:

1. **Use the ./claude/tmp folder** to save progress and document design decisions:
   - Create markdown files to document current design choices
   - Save work-in-progress notes and implementation details
   - Store any relevant context for resuming work later

2. **Before starting any task**, analyze the ./claude/tmp folder to:
   - Check for existing documentation and design decisions
   - Look for work that can be continued or built upon
   - Understand previous approaches and rationale

3. **Maintain a tasks-in-progress.md file** in ./claude/tmp that contains:
   - List of all ongoing tasks
   - Current status of each task
   - Key decisions made for each task
   - Next steps planned

4. **When asked to continue previous work**:
   - First analyze all files in ./claude/tmp
   - Review tasks-in-progress.md to understand current state
   - Use the documented context to pick up where work was left off

5. **Keep up documnetation in ./claude/docs folder**
   - This docs folder will be used for any persistant information
   - Put any persistant information others should know in this folder
   - Document processes, requires, styles, systems, and anything else you need
   - Use folders to organize within the docs folder
   - !! Keep this folder up to date as you develop