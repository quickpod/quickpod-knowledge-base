# Can I use my own Docker image or a private registry?

Yes. In the console, create a template (https://console.quickpod.io/templates/create) with your image name and Docker options, then launch a pod from it. For a private image, fill in the template's private registry fields. With the CLI, a public image can be used directly: `quickpod-cli pods create --image`.
