# Acceptable Use Policy

Effective date: 25 December 2026, 20:00 UTC. Section 6 (mining) as changed: effective 2 January 2027, 12:00 UTC

This policy says what QuickPod may not be used for and what we do when it is. It is part of the [Terms of Service](https://quickpod.io/terms) and, for hosts, of the [Hosting Agreement](../hosting/hosting-agreement.md).

## 1. Who and what it covers

* Every account, every person or program that uses an account, API key or SSH key, and every workload in a pod, job, cluster, serverless endpoint or volume.
* **Hosts**, for the machines they list.
* **Resellers** (accounts we have approved in writing to resell QuickPod capacity, see section 15) and **their customers**. A breach by anyone you give access to is treated as your breach.

Capacity on QuickPod comes from independent hosts and from third-party suppliers whose capacity we list. A supplier may set stricter rules for its own capacity. Where it does, they are shown on the offer and apply in addition to this policy.

## 2. Illegal activity

Do not use QuickPod for anything unlawful where you, your users, the machine or the people affected are located. This includes:

* fraud, phishing, identity theft, money laundering, terrorist financing and schemes to deceive people;
* selling or promoting illegal goods or services, such as controlled substances, weapons or counterfeit goods;
* promoting or supporting terrorism or violent extremism, and threats of violence;
* harassment, stalking, intimidation and incitement of hatred or violence;
* gambling or games of chance offered without the licenses the law requires;
* anything that would make QuickPod, a host or a supplier break the law.

## 3. Child safety

Do not create, generate, train a model to generate, store, process or share child sexual abuse material or any content that sexualizes or endangers minors, whether real, altered or synthetic. There is no exception for research, testing or model evaluation.

When we learn of apparent child sexual exploitation we suspend the account and the pods at once, preserve what the law requires, and report it to the National Center for Missing and Exploited Children (NCMEC) and the competent authorities. We do not warn the account first.

## 4. Intimate imagery and deceptive synthetic media

Do not:

* create, store or share intimate or sexually explicit images, video or audio of a real, identifiable person without that person's consent, including synthetic or altered ones;
* create or share deepfakes of a real, identifiable person that are meant or likely to deceive, defame, defraud, harass or manipulate, or to interfere with an election;
* impersonate a person or organization, or misstate where content comes from, in order to deceive.

## 5. Security and network abuse

Do not use QuickPod to harm the security or availability of any system, network or data, ours or anyone else's. In particular, do not:

* create, store, distribute or run malware, ransomware, spyware, botnets or command-and-control servers;
* carry out or help denial-of-service attacks, flooding or amplification;
* scan, probe or try to access systems, ports or accounts without the owner's permission, including password cracking against others' systems and credential stuffing. Testing your own systems, or systems you hold written authorization for, is allowed;
* intercept or tamper with traffic or data that is not yours;
* run open proxies, open mail relays or anonymization services used to hide abuse;
* send spam by any channel, or host content promoted by spam;
* forge packet, e-mail or protocol headers to hide the origin of traffic.

## 6. Cryptocurrency mining

Renters may not use QuickPod to mine, validate, farm or plot cryptocurrencies or other digital assets, on any machine and with any kind of credit. A pod used for it may be stopped and removed, and the account suspended.

This ban is for renters. Hosts may mine on their own machines while the GPUs are not rented, as long as it does not affect rentals or the platform: the program must leave a GPU before a renter's pod uses it, and must not slow down or disturb renters on the same machine. Idle Programs does this for [Ubuntu](../hosting/idle-programs.md) and [Windows](../hosting/idle-programs-windows.md) hosts.

## 7. Sanctions, export controls and countries we do not serve

Computing on QuickPod is subject to United States export control and sanctions law and to similar laws elsewhere. You must comply with them. Do not:

* use QuickPod from, or for anyone located or resident in, a country or region we do not serve. Today these are **Cuba, Iran, North Korea, Syria, Russia and Belarus**, and the regions of Ukraine under occupation: **Crimea, Sevastopol, Donetsk, Luhansk, Zaporizhzhia and Kherson**. We block these by the country you connect from and by your billing address, and the list can change;
* give access to anyone on a restricted-party list of the United States, the United Nations, the European Union or the United Kingdom, or owned 50% or more by such persons;
* use QuickPod to design, develop, produce or use nuclear, chemical or biological weapons or their means of delivery, including missiles and unmanned aerial vehicles;
* use QuickPod for a military end use or end user that export control law restricts, or for developing advanced semiconductors or supercomputers where a required license is missing;
* use a VPN, proxy, false information or another person to get around these restrictions or our checks.

## 8. Export responsibility for your data

You are the exporter of your own models, weights, software and data. You are responsible for any license needed to move them and for not making them available against export control law. On request you must tell us truthfully who you are, where you are and what the use is. We may refuse or stop a rental when we reasonably believe it would break sanctions or export control law, or when that information is not given.

## 9. Intellectual property

Do not infringe copyright, trademarks, patents, trade secrets or other rights, and do not circumvent technical protection measures. You need the rights and licenses for the software, images, models and datasets you use, and must follow the license terms of open-source and third-party models and datasets.

## 10. Privacy and personal data

Do not collect, process, disclose or monitor personal data against data protection or privacy law. This includes collecting it without a lawful basis, covert surveillance of people, and tools meant to track, profile or identify people unlawfully.

## 11. Regulated data

QuickPod is a marketplace of independent machines and is not certified for regulated data. Unless we have agreed in a signed written agreement, do not store or process:

* protected health information under HIPAA;
* payment card data such as full card numbers or verification codes;
* classified information or technical data controlled under ITAR;
* any other data that needs a certification, a data-location commitment or a contractual undertaking we have not given in writing.

## 12. High-risk uses

Pods can stop or be interrupted. Do not use QuickPod where a failure could lead to death, injury or severe physical or environmental damage: life-support or medical devices, nuclear facilities, air traffic control, aircraft or vehicle navigation, mass transit, safety systems of critical infrastructure, or weapons systems.

## 13. AI workloads

In addition to the rest of this policy, do not:

* train, fine-tune, evaluate or run a model on data you obtained unlawfully, including data taken against a website's access restrictions, a contract or the law;
* build or run models meant to give material help in creating biological, chemical, nuclear or radiological weapons, or to attack systems you are not authorized to test;
* generate content that sections 2 to 4 prohibit;
* deploy a model that makes legally significant decisions about people (employment, credit, housing, insurance, essential services) against the anti-discrimination, consumer or AI laws that apply;
* present AI output as human-made where the law requires disclosure.

You are responsible for the models you run, their output and what is done with it.

## 14. Platform integrity

Do not:

* try to break out of a pod or weaken the isolation between your workload and the host machine, the host's network or other users' workloads;
* access or try to access data, memory, storage or traffic of another user, a host, a supplier or QuickPod;
* attack, damage or interfere with a host machine or its hardware, for example by deliberate overheating, overclocking or flashing firmware;
* interfere with metering, billing, spending limits, quotas, rate limits, monitoring or security controls;
* open several accounts, use a false identity or work with others to get trial credit, bonuses, referral rewards or prices you are not entitled to, or to get around a suspension or a block;
* manipulate the marketplace: orders you do not mean to honor, renting from yourself or a linked account to create artificial prices, volume, occupancy or earnings;
* benchmark, test or probe machines in order to map our infrastructure, identify hosts or suppliers, or influence prices, rankings or availability;
* put an unreasonable load on our systems, on hosts' networks or on shared resources;
* scrape the console or the website, or use QuickPod by automated means other than the API, the CLI and the documented tools.

## 15. Reselling and external suppliers

Reselling QuickPod capacity, or offering it to others as a compute service under your own name, needs our prior written approval. Without it, you may still build your own applications on QuickPod and offer those to your users.

An approved reseller:

* is responsible for its customers and what they run, and must bind them to rules at least as strict as this policy;
* must know who its customers are to the extent the law requires, and must not serve the countries and persons of section 7;
* must use only the documented API with its own keys, within its account's limits;
* must act on abuse reports we pass on, and stop a workload when we ask;
* must not contact hosts to move them to another platform.

### Capacity from external suppliers

Some offers on QuickPod come from an external supplier: another platform or operator whose machines we list, and not a host who joined QuickPod directly. For these offers:

* the offer is marked as supplier capacity;
* you rent from QuickPod and pay QuickPod, at the price shown. You have no contract with the supplier;
* the supplier's own rules, where stricter than this policy, are shown on the offer and apply to that rental. The supplier may require us to stop a workload that breaks them;
* the capacity may be unavailable from some countries, may need a paid balance, and may be reachable only through network relays;
* to handle abuse or a security incident we may share the technical details of the rental with the supplier, but not your name, e-mail address or payment details, unless the law requires it.

## 16. Rules for hosts

If you list machines on QuickPod, you also must not:

* access, inspect, copy, record or tamper with renters' workloads, data, memory, storage, traffic or credentials, by any means, including the host operating system, drivers, firmware, debugging tools or physical access;
* modify, disable, imitate or interfere with the QuickPod host software or its protection, erasure and reporting functions, or report false hardware, location, availability or performance;
* stop, pause, slow down or take back a running rental, other than as the platform provides for the offer type;
* list hardware you do not operate or that is not available, or publish false or duplicate listings;
* rent from your own machines or through a linked account to create artificial occupancy, earnings, ratings or prices, or use the marketplace to turn credit into payouts;
* give false identity, tax or payout details, or host on behalf of someone who is under sanctions or located in a country of section 7.

Your machines may be rented by QuickPod users and by customers of approved resellers. The same rules protect both.

## 17. Your responsibilities

* Keep your password, API keys and SSH keys safe, and tell us at once at help@quickpod.io if they may be compromised.
* Secure what you run: access control, updates, and any service you open to the internet.
* Keep your own backups. Pods and volumes are not backed up for you.
* Help in good faith when we ask for information to look into a suspected breach.

## 18. Monitoring and investigation

We do not routinely look at the content of your pods. To protect users, hosts and suppliers, our systems collect and analyze technical and operational signals such as resource use, image and process names, network connection metadata, health signals and account activity.

We may look into any suspected breach, on a complaint, a report from a host, a supplier or a reseller, an alert from our systems or a request from an authority. While we do, we may restrict the pods or the account, preserve information and ask you questions. We may disclose information to authorities where the law requires it or where we believe in good faith it is needed to prevent harm.

## 19. Reporting abuse

Report abuse to **help@quickpod.io** with the subject "Abuse report". Include the IP address or pod link, the date, time and time zone, what happened, and evidence such as logs or message headers.

Do not send us child sexual abuse material. Describe where it is, and report it to NCMEC or your national hotline.

## 20. Copyright complaints

Send a copyright complaint to help@quickpod.io with the subject "Copyright notice". It must identify the work, the material and where it is, give your name and contact details, state your good-faith belief that the use is not authorized, and state that the notice is accurate and that you are the owner or act for the owner, with your signature. We act on valid notices, tell the account concerned, and accept a counter-notice from an account that believes the material was removed by mistake. Accounts that infringe repeatedly are closed.

## 21. Enforcement

When we reasonably believe this policy is breached, we may, in proportion to the breach:

* ask you to stop or to remove content within a set time;
* warn you;
* stop, restrict or remove pods, API keys or network access;
* suspend all or part of the account, including new rentals and top-ups;
* for a host: unlist or remove machines, and hold or reverse earnings obtained through a breach;
* close the account;
* report to and cooperate with law enforcement, regulators, NCMEC, payment providers and the people affected.

We normally tell you first and give you the chance to put it right. We act at once and without notice for child sexual abuse material, sanctions or export control violations, security threats, attacks on other users, hosts or suppliers, a host tampering with a renter's workload, self-dealing or laundering through the marketplace, mining, fraud, a risk of harm to a person, or where notice is not allowed by law.

When we close an account for a serious or repeated breach, we may keep from its balance the cost of the damage, fines and third-party claims the breach caused, and we do not refund funds that are, or are reasonably suspected to be, the proceeds of fraud.

You can contest a measure by writing to help@quickpod.io within 30 days. A person reviews it and tells you the outcome.

## 22. Changes

We may update this policy when the law, the service or the risks change. The current version is on this page with its effective date. For changes that matter we tell account holders by e-mail or in the console before they take effect, unless the law or an urgent security or legal risk requires an immediate change.
