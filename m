Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904409;
	b=cEPtO5L4faAT4waCMTtVdRTUg1pOhtmCZyxuPmHq0zX+lEcOuvCtwa3bLqTnhyUppQ0O
	 hy0ZqJ7EiEC0GX8CFiVCSF5eJWoZLRl26iN5nAtKvIhyBvBPUpNsE0hUpUzsMyihNY2gM
	 fSkVS3WO6ldPlFDOoNgase9Tjx5IT8ccmMlNCWuMExuksEQt5AeD6iJ9WabYXmgQKbKFh
	 3NzjRQPkOfiy42F57u9zCj4Deswy5a+/xShoyk8we3ONtvuAizdczpkDscALTV1oUGzcN
	 iKxB2Siq9KzP4PeoeL89Xfh6Fzl+VwYZ8Mjzg5DXW0YQIQ6JxJlBveKZn07Y3S8XksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
	b=bjD4n8x64vfv0tQGcxwT/SnQLTbEMQAIb50/zm4jYcwCxEmeG6IXNyIwxDUJUMghmIZs
	 AbxbLZ9xvV/6IEACa/++h2aNFVCuBaMa/Q/ESQtS7ZZ/5AtEBQc9dLaUco0/s7g9yaw8B
	 FxOA/navVF3NzWubHEeJg3t3NucqxIjuR2XZzBnxTxkHmx/ry58kvlPHUiPoiCQzu9FVj
	 SXb7jZUJuwS1RioPxggqIqPX0RX3Gsw2fbOMfBmg0GINyUejM/swylLf+p7DFcUteSB/Z
	 FDHuZgyOBau4bmWFkEDTfHsUa18VXGqvTZUkEmsB6tluohAfZSiDICnsHZjJtuf10PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145B6606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so217978b3a.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904408; x=1797509208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=M8pDlIwJlB0eMEwJ5+uqpRqzqj3dGiEgPSVGZMPkt0ixNgYErBCHT91xLkpP5sf07v
         dxBG1xbDCElIE7pq5ICEjVniwTrueXu9RZVQpnrBBnaPgTvpYVce2Wiox2/+7lQ9On1Y
         QFgLLA+L6F7WW9C7XnY9hnJtLrcuEuUHqetePDaB4ee9NtIFZkZWPXjSvSGXabvEMUOi
         E4KuZqey2ZOke630ilnUF0TJW18kcm9aSbyDOFww4dh43rc5exnZxs7YeZElnk4W+ujY
         Knv50Qtx37BpX0NrU4PTGY4MceXXsyS7Uupatdv/21RJhtHAUy91tpTWbd1BqiNIMsBX
         vgow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904408; x=1797509208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=R7+YcMoioqDXiAO/eKvN32kU7jat5iTrvAYP+cydvhXdQyBKWmCfOGvxkpGvXWQk7i
         ykrhwEIHAgx9aU0PPn3gtA6FnzV1ev3zaPFY6vgYxrXsMy4XU6iD/Yq186pjr7KMoXWq
         wY05oV3kXZ3DBMp6aEoabO6TPGzh/L7Sk7+h8CFN18QnOGrmFjFUPENMIe9f3GCh/8WK
         1Up6SsslicSXgSy2YKK+6zH4GnyLqx/KfAm8Y3o2MRdA9ToPbU2XuxjprjHknHCI9U3G
         nm7xhvVkzj3Ke/TCKDsypsp2dB8wmGrHhsmpGbR42BvBkVpyG0fiMUysRKlvnHLoBArg
         Hc/Q==
X-Forwarded-Encrypted: i=1; AL+hErFf/DtChOdehp95ZM7Fb0ly/QVQn0G7fAARvc68hrFUlvtWgzwaXdpiJYGNRPpWpMrSYWyiS2QifDIV@vger.kernel.org
X-Gm-Message-State: AB4q+uHDDEvVCMRGpj1brWwWNTEhkWSJCtFokT29zVcFt2R+Dkqfrp1v
	rxsFCxpkbbKjWDFI2QvZyfmFdq0xm2QUyTCcNMwNPeRgl8YGsrzvZ9/h
X-Gm-Gg: AZFdTZdEguyOaw1ODl+LCyO/ZpuZ/Qzs6JGFfaj1X7qVjq0gN+6Z6wroR0w48Z+DQSk
	JHVaggAoBIX8U4AkQaiwwitkaXvlOkb1poRCPAXDqbbQaPKw60mIQ1xXmaO+yekZH6hY64KK4R7
	/4SJFQC9eqQoBx2yNyq3n4Yh7bua6n2IBJ1WrU858iDXUmlpEFpslg9BQZIg4qU0JSLR43bg8uW
	Az9TRuq854Xv5x5AkmmnLApEXEJN/39MYiSPQVrYlDU5I/bn2Bgw5tMWspvJ9LCuhrkPg+lXJaH
	+K66lYr4oNhR4xrVm6qeIsNCU7sNT5g8C05dqP1DtXGz38yi6bAeuCdSppqvn8KzOa+YOoIFGRL
	jRKwXEMkiMzBLRr5tNMbCqzGLK5+dsmD57NtgikHKNBwaenctvx2Zwiu+Bvn9Z+Ds2FsbGWtmwn
	UWT8s1ThvtS4NGe4EHAZ7YLGdsctDzjRhAhCRQ+EoDzzt3EaQoMQsTG/TEU7R4ZequNjJPBHzcy
	MVC3ilNxeaEbmFUXE1rIIy7QhvAryHB3CV1zqPKp70kJUWt01XLj7dzFuNr+nwDjVeAW0axEDTE
	HTjHB0h+7BNJ4J635jZCinqfRXUwPkxYqDkPiYX2yXo05mUd+Kcp6lN/UfL+pMaiHurwI82oUfJ
	hW14LokyWwMckLbMJCP2lTFNsHIfSFeLKUo+1W1uOZW/N96ppVUtR
X-Received: by 2002:a05:6a00:2ea7:b0:8e3:8df6:2d86 with SMTP id d2e1a72fcca58-8e4fb4c04e0mr6372036b3a.6.1796904408129;
        Thu, 10 Dec 2026 04:06:48 -0800 (PST)
Received: from [192.168.10.194] (M014010134098.v4.enabler.ne.jp. [14.10.134.98])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1832968b3a.17.2026.12.10.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:06:47 -0800 (PST)
Message-ID: <acd10066-fc1c-4095-838d-f31f5b74eb9e@gmail.com>
Date: Thu, 10 Dec 2026 21:06:42 +0900
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
 <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Language: en-US
From: Yogo Yoneda <yogo.0917.sabu@gmail.com>
In-Reply-To: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Adrian,

thanks for the review.

On 03/12/2026 ..., Adrian Hunter wrote:
 >> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address 
equivalence. */
 >
 > What has it got to do with PCI?

Nothing, the comment was wrong. For v4 I've rewritten it to say only why
DMA is not used: I have not verified yet at which addresses the
controller sees system memory, so the driver uses PIO for now.

 >> +    .quirks2 = SDHCI_QUIRK2_NO_1_8_V,
 >
 > But you are already using "no-1-8-v" property

Right, sdhci_get_property() already turns that into
SDHCI_QUIRK2_NO_1_8_V. As whether the IO lines can do 1.8 V is a board
property, I've dropped the quirk from the driver and kept no-1-8-v in the
board devicetree.

Thanks,
Yuugo

On 2026/12/03 17:16, Adrian Hunter wrote:
> On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
>> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>>
>> Add a platform SDHCI host driver for the SiRF AT550 using programmed
>> I/O, as CPU-to-controller DMA address translation is not yet validated.
>>
>> Use sdhci_pltfm_init() with default platform ops and
>> sdhci_pltfm_remove(), leaving bus width, clock limits, and
>> card-discovery constraints to the device tree.
>>
>> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>> ---
>>   MAINTAINERS                    |  1 +
>>   drivers/mmc/host/Kconfig       | 10 +++++++++
>>   drivers/mmc/host/Makefile      |  2 ++
>>   drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>>   4 files changed, 63 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1164152dc..9d02a79a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>>   F:	drivers/clocksource/timer-at550.c
>>   F:	drivers/input/touchscreen/at550-ts.c
>>   F:	drivers/irqchip/irq-at550.c
>> +F:	drivers/mmc/host/sdhci-at550.c
>>   
>>   SIS 190 ETHERNET DRIVER
>>   M:	Francois Romieu <romieu@fr.zoreil.com>
>> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
>> index 79bfc425e..72e7c279a 100644
>> --- a/drivers/mmc/host/Kconfig
>> +++ b/drivers/mmc/host/Kconfig
>> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>>   	  module will be called litex_mmc.
>>   
>>   	  If unsure, say N.
>> +
>> +config MMC_SDHCI_AT550
>> +	tristate "SiRF AT550 SDHCI host"
>> +	depends on MMC_SDHCI_PLTFM && OF
>> +	help
>> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
>> +	  Firmware must configure the peripheral clock and pin multiplexing.
>> +	  DMA address translation is not supported by this initial driver.
>> +	  Card discovery and bus frequency are configured by the device tree.
>> +	  To build as a module, choose M; it will be called sdhci-at550.
>> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
>> index fd043afab..6f7b0dd14 100644
>> --- a/drivers/mmc/host/Makefile
>> +++ b/drivers/mmc/host/Makefile
>> @@ -115,3 +115,5 @@ endif
>>   
>>   obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>>   sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
>> +
>> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
>> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
>> new file mode 100644
>> index 000000000..c1f7399ad
>> --- /dev/null
>> +++ b/drivers/mmc/host/sdhci-at550.c
>> @@ -0,0 +1,50 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */
> What has it got to do with PCI?
>
>> +#include <linux/mmc/host.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +
>> +#include "sdhci-pltfm.h"
>> +
>> +static const struct sdhci_pltfm_data at550_sdhci_data = {
>> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
>> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,
> But you are already using "no-1-8-v" property
>
>> +};
>> +
>> +static int at550_sdhci_probe(struct platform_device *pdev)
>> +{
>> +	struct sdhci_host *host;
>> +	int ret;
>> +
>> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
>> +	if (IS_ERR(host))
>> +		return PTR_ERR(host);
>> +
>> +	ret = mmc_of_parse(host->mmc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	sdhci_get_property(pdev);
>> +
>> +	return sdhci_add_host(host);
>> +}
>> +
>> +static const struct of_device_id at550_sdhci_of_match[] = {
>> +	{ .compatible = "sirf,at550-sdhci" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
>> +
>> +static struct platform_driver at550_sdhci_driver = {
>> +	.probe = at550_sdhci_probe,
>> +	.remove = sdhci_pltfm_remove,
>> +	.driver = {
>> +		.name = "sdhci-at550",
>> +		.of_match_table = at550_sdhci_of_match,
>> +		.pm = &sdhci_pltfm_pmops,
>> +	},
>> +};
>> +module_platform_driver(at550_sdhci_driver);
>> +
>> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
>> +MODULE_LICENSE("GPL");
>>
