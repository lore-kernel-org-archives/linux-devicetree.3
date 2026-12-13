Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172418;
	b=dxVx9tIAThOONB1O/N6BJpiD1dgtG2BLjmE9FP2fM8TeXLHe648tMtplj3WfKMop7uzD
	 YLjVCOShw4NcBHy2bBKigx5sEDHuvm8u+Z9aRiCR0pW79csVUDbMqamIjn97KBSK9Zs7Y
	 C/GMdU028GXETWGrXojXwkchIjrUBxgzxCx55khut8oau3uzJ+FenJu8oBIyC/9U7Ya0I
	 3/wlCdItldwiI73gWOiYzltKgRkLaeigY8Yv5Ym+q5jno3mlmTItklATCyZdiBPWP0wXp
	 5L8iiMKoWEnpxUYZesORw2uiRsxOATzaXbH5aIVxmlwztsJ5WOZo+rXUrPeFpA6Y9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SD5G771sphL4WDrQX33s/sZP/iBusv02RRKzGbcwzvM=;
	b=b9SVoWcIbraS1BWtjHFW9+3OAdX9HEPHsr/lrFx+ESNA6aSe3U8QAdDlm3N0OhRL0lWd
	 UQvibto1EN9+2bewfRSq34GsZnMraILksiQousA3uTb05VPx6AwAd9WeYpvmGSNDwjxo9
	 n1PQjn2w0X2q1J8JlmvZ+N6K9dntDUCZUXGTvux/kFaj1gNV1KQkU+81pQuZIawsgrUkA
	 K2SVqouKADJ24kNqu/7nrHWtz0dSBJbKWViUsHa/UVytrMTTqQlu/g/E4Vy3FzhsUO/+g
	 07KTVyAB0KH184kmHzvmRMb+/vojnge4jXxHNKi5c4jYFdl0R/M2WLBMVak4maBsQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8z6d348;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708F9606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8z6d348
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso3646465eec.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172417; x=1797777217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD5G771sphL4WDrQX33s/sZP/iBusv02RRKzGbcwzvM=;
        b=d8z6d3483Vk/QjJnp5mWfl1Qad/D+Js4+qAewspHt8yWX+U3bPqlBTan4QgN43HehH
         pUw/3JHjLTkJUovLpiZv6lMyUHqnuzloxXmRORRK3yJKZJStU+RfZnMl0dYY1YBXJqym
         Jbfh6Snyrr0kfAr0YX94WFK8AYq5bJeSwmjCycPLpGzgKzlEMQ8Y78/Zn0JE8n+/U+Br
         pZg6Yzva7BQYTVM02ODEjM/eQEFqXYbBB1B9N0ZRKaEeExcFtMfO1NRulzm/Fgj6njyq
         n3GsnvjnuVSk/BMZ2Z7FZBbe+7hdOfJT1UZEF4SazfvxvGL0lydfqUaDMYg+YH5XNq4D
         4/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172417; x=1797777217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SD5G771sphL4WDrQX33s/sZP/iBusv02RRKzGbcwzvM=;
        b=Z1g5MumlTHnPXHfYnQ+clrZNNDQqxFgDTB1SyOg5clBVO9hKEktx/m9m12y6HrUe5z
         nQFMklHR4yu+pCR69w7BIOwJBx/L3hqtUKTdZtNubbKlNXpCqhiqWnSi7Cm0lYP/u5+S
         SYllBIfFx/37PtpeFRwtGsVWsWfyjExAEq5r59xcBfknwHOXxt417gZxpLXen10NItqg
         b8zmTWawsjpLdcQDofH85fQhv2Ew2iiHSbw1bzaBBcpLKeFZb68yTQgDu3I5iaEvjkNw
         on2oCQ7/+aNJ45u9VwzpTqugTfORn+feQcHrkkFRz60DhQdG//db5MfCJ8RQA9tdteyo
         HOCw==
X-Forwarded-Encrypted: i=1; AL+hErFTKSaJMMkw09U9Qchna3SN4yyR9q9Fq14i8c6YvAM+MlQXIfeiqCL39JHDlQltqVRkL6SB1aNrbaDb@vger.kernel.org
X-Gm-Message-State: AB4q+uHFaqBaqEY5RdcQKlrT1BMrhdBorpefonyP9sKEj/FkzDhvDExe
	fEsYZFMdjnshy/eOR4+CXS04V9VJkAMPtcNKr4v3y3KmbYL/plCTt5pO
X-Gm-Gg: AZFdTZfxib9/xnbpHd60LBP6HnzBldE+iVxy6pU5lNcyYEm1oWbkPwM8rZW5HlT2iTu
	OvYvDFFc2SovzKAWQSks69v8jS2PDbIlcwOthh9KhAoJfuypHG1OO7Psk2H7xW0zJPFG4F5zDVZ
	9kmedc33hb+MtBb+LN1cCH0Z0GZs1Su1x6CGpR0jKaRurgmqJLzrQZhE07yfSJ/PxpCcFF2HD2W
	9ryuKfwAkU3T+84djRKAUg10Lrwpepi1xzsQfpwNMS0EMmw11dMBodfYu6sabqaoEv7lLmu4Rap
	TFR96yEkqNC/5CdBSk9vU4gYkbEJvoM40GPqaw05sxeP4njgzckglW/gUk0oZGXPi8FxVkr3pN4
	0/twCAr+HWoYcZOghN/GYpd+ZfwFE0q55zs/uE4lKGQSNOFUBRyliCf16H9RsCMO2XtQGD6wol6
	52C7OeMYMcM/3VM/apWJNEJOUt6gWmzdl+Rw97XfyCsBaCfBJuR/TcIsr3aLD836tDzZdo0ZXVM
	uTI0hcBSdTKmvQ7vcUcX1QGpPkaL6yWowgGpi3ZoHn9prPEPDZYI2ne1nqRX654D029/NplVqw3
	QxbOEjB0C6mjmzFRigwuFR+vwLKa3+oDAQUnKpY4U8rMD43IOa5qm4F3dGDR
X-Received: by 2002:a05:7300:dc0d:b0:389:9662:df38 with SMTP id 5a478bee46e88-389fc804e18mr4343101eec.5.1797172417428;
        Sun, 13 Dec 2026 06:33:37 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:95c:2128:a1b3:c700])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm20579839eec.17.2026.12.13.06.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:33:37 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Sun, 13 Dec 2026 23:33:18 +0900
Message-ID: <20261213143318.2359117-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
References: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 13-12-2026 12:05, Kuldeep Singh wrote:
> Can you try with this series applied too for sdhc-ice?
> https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/
>
> If still issue persists, kindly share the logs so that I can check more.

I tested the v13 patches 1/6 to 4/6 (5/6 is for the monaco, 6/6 is for the lemans; neither applies to this SoC) on Q6A - BOOT.MXF.1.0.1-00549-KODIAKWP-1, but problem still occurred.
I have not tested it on Radxa's newer firmware, 260916.

The following is log

[    0.000000] Kernel command line: boot=UUID=1312-3204 disk=UUID=9e406edf-42b3-4bd9-a7bd-7e6831abbf6c quiet earlycon console=ttyMSM0,115200n8 console=tty0 coherent_pool=2M irqchip.gicv3_pseudo_nmi=0 systemd.debug_shell=ttyMSM0 ignore_loglevel initcall_debug keep_bootcon
...
[    9.330260] calling  qcom_ice_driver_init+0x0/0x2c @ 1
[    9.335555] probe of 7c8000.crypto with driver qcom-ice returned -517 after 2 usecs
[    9.343442] initcall qcom_ice_driver_init+0x0/0x2c returned 0 after 7895 usecs
...
[   14.070549] calling  sdhci_msm_driver_init+0x0/0x28 @ 1
[   14.075948] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 11 usecs
[   14.075983] initcall sdhci_msm_driver_init+0x0/0x28 returned 0 after 66 usecs
[   14.076079] probe of 8804000.mmc with driver sdhci_msm returned -517 after 9 usecs
...
[   17.331007] qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
[   17.346200] qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
[   17.353616] qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
[   17.362538] probe of 7c8000.crypto with driver qcom-ice returned 0 after 31729 usecs
...
[   17.694968] probe of 8804000.mmc with driver sdhci_msm returned -517 after 4 usecs
[   17.695028] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 4 usecs
...
[   25.924313] hub 2-0:1.0: 1 port detected
[   25.932448] probe of 2-0:1.0 with driver hub returned 0 after 15877 usecs
[   25.946448] probe of usb2 with driver usb returned 0 after 29902 usecs
[   25.959927] usb usb3: We don't know the algorithms for LPM for this host, disabling LPM.
[   25.977533] hub 3-0:1.0: USB hub found
[   25.985287] hub 3-0:1.0: 1 port detected
[   25.993410] probe of 3-0:1.0 with driver hub returned 0 after 15880 usecs
[   26.007594] probe of usb3 with driver usb returned 0 after 30119 usecs
[   26.021073] probe of xhci-hcd.2.auto with driver xhci-hcd returned 0 after 206146 usecs
[   26.037554] usb 1-1: new high-speed USB device number 2 using xhci-hcd
[   26.038773] probe of a600000.usb with driver dwc3-qcom returned 0 after 230402 usecs
[   26.067881] probe of 18591000.cpufreq with driver qcom-cpufreq-hw returned 517 af
##### Here is reset
--- next boot (XBL) ---
B -    299784 - PMIC A:2.0 B:1.0 C:2.2 I:1.0
B -    301584 - PM: Reset by PSHOLD
B -    303932 - PM: Reset Type: Warm Reset
B -    307257 - PM: Warm reset count:0x1

Thanks,
Shigeaki
