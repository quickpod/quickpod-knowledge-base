# My pod is stuck starting or does not start. What should I do?

1. Open Logs on the pod card first. If the image is still downloading, wait: large images can take several minutes.
2. If the log shows an error from the image or the start command, correct the template and Reset the pod or create a new one.
3. If the pod runs but the app does not open, check that the template publishes the port, for example `-p 8000:8000`.
4. If nothing moves, destroy the pod and create it on another machine. Use "Report Machine" on the pod card if the machine looks faulty, or open a ticket on the Support page.
