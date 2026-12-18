Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594488;
	b=uaG8ZDaLMcpFo5vpStM8XM4EF6ImTTS572ccPNca7axGbVzmTmchALU6qzSHadxdhZpB
	 tioNgr2ZKd/5TvZACbnLQoiXfSsUG9dys6Qj0UAzkw2r3vpi5rk6UdZZ+trcI09A1B12x
	 oMK/W88eHj2jnXj++hEajCSREjFJvmcbHl9JGefDNxXfjPsweWLnRgpKRkzd5IjA2Tg+F
	 yuyMKrx7za06SQATFk2ARfYOqYoPsPgs+4zEnceoE0zmyXXagZpTwU13kb8TGIbuvA56D
	 9uXYpkFsMR0L2/uJMR0Q/v6oXeIHJNHOeLpe7oqG/j1YQwPj1jh8ildKPjVIcNOa/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=MZvp8sUF1tpONr+Gh95MhMVPpGq0CyJhgoe9tzqA62Vv4NmFULQHCg+aDY6+JxJ/qXo7
	 dYDDJ0Zdp7+rjayxAzT1qlHSLTR//9chZ7i9zwdytJPbaQLvI0wZTMDG8C5vu6lBgmQUQ
	 8n4mxj8vyulH4SakjMZTgrgdtcux7diMljeoclHniFF+qz/Mg2kadplMHdfJSKvUfs5F6
	 6pF0PGAtodrO8xk4huetXrz5avystdIlRb/OIGxjpqww3medNaNCX/A0yLy3flMGrQe/V
	 SXPRCght4rXhRT21W76ISmlEcpG+/MwlPhV0hBGbapvjVaKILVTAZYVwZSQKeQpinUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E19606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E19606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2080963a12.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594486; x=1798199286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=cb1bEDAs9/YoCVdxTgndZmK5MC3yN9adyuDRYLDnJTn85+gFBEVxehPnSeg1ggg9QT
         gP1QwsuQEEe7FzyCmGVtf5yUxp3yZp02UZ3cwvB4ldxxk10GVk1bltNPYJ8+ZYUaunx9
         z4qWBp1g8w+yQ/74Dngj40O9zY4tjGPKtuTavb91RhYMl1wZSLdaHHKudtBMSDbi2Oxu
         dgOGtq9z6XFm3eWv8rRqBBLgK5PIC5IRgFcQa6L1SelGiGGkDbWYpGr+vuSrHEyMC4MX
         wjDO4hb4cgdZJmgibccIG2X+F/7IFLYd8faeSuLr27lhq2wZQ0170SOL2f0EtfOQhQxb
         Jm0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594486; x=1798199286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=1/JlXFCUd+P7SWdTP142oOHYSyHoMIinZZbnExboFU/rgev123oli+kR5TIBqghDWT
         3tV8XtkvahV8rNFuJdZKdSqPSfXwUjUlUSIiE2uVcmRaJEY274gix4YdSYGIBJqcSyCN
         zvbtOIoxJH3o9UwWwKoyvMdOygstz/B3CfhBYlKHSBHsBagSVBzB8TcLNEsQ7ZmSi8Qq
         hGBxTdxDETpizOoPvp4i4Uvtl4Qozal4/l7Rc7CG7srpPgTX9mYo3eEuJ14KEKdY/ACv
         Fy54Q+EP93CG3EUKVbGgJQ2EcXSveziql9jLhWc+EFrtZv6w12c/bxWkfqk4GB1hp85c
         l7Vg==
X-Forwarded-Encrypted: i=1; AL+hErEGRZzzVSCFFE+Ssq6ABxxjaYkFPaVwKB01OE6n9hCebOCXru/CaTvdpiIakDPNEoOlx4e3n+Dlq7i1@vger.kernel.org
X-Gm-Message-State: AB4q+uF6wgGdUm6xDl0FOGk3XfLQejdPKlwrtP7K7bH09Z5hlDHaLxyV
	Ln5TlU5t/8wqQwhnbMn6STP/3c0Ph4HXTc3fGgK6GrPROhhqUKFJnlI+8zjaKrsi+g==
X-Gm-Gg: AZFdTZc5/44qBk5sDNkI8uITqgh+3xr5re3ib8vwKJNls/FgAO0C1D2d0Z65sqvd+kK
	O7yqmrQSKgAP2Ah9Volj9s3HMlDQzpq3uNnanih6c7g1njfbHOrE+eoJZANAEUxZhcqjFHUst+i
	CmOB73mlW248KS9njue8FZ7j8KMxp+fixzq6B659KRTe3makLQHvcENAQ/wDccp/wST/HO7R9PX
	Vnid5PV3hzPC2PfYW1ODavgnDhHlHZb8tWvhjuWSR+EfQjuLmFsD7PAnHmZ28/rsgrjow4BbirP
	a3zYmo7nxvLAIslmZez+yB9CPvYj5UqxsPJunhXgtJbhXohhQEvcBxyLBdnQhquyDznUqtn0Kce
	g9UPLXt2fnLuxsE7h6X91f/fZfYzNRlkOB79e01/sv1UwzQjmWRTu/J1mgDVspY79NCghowot/D
	kdCmPRVoMxmeWiAIyMWvlthRq6I191r3vkkoWncVkgUktZjwIiKhFOxf1CgiliLrZUgIkmIxDoq
	CRaf/ZC/XMJjmkWAZ66kV4M3277XYVcuWsxQ9YuK0e6Eq5Web9ybgQDfIBzcBHH8ZyIgPm9Z0Zw
	UiLM9b370SffJ0VwsB01qBt3Y3ddvEh38lRZ62CsotCHCsVKIiVq3j9CPkO7/WoNaRxCSTgQ1ql
	/1M2YNxWRfNGMlw3Itus01s6y8DOby6ItVPwMccNAjSjmpIfgj3hnSDNWuwmi6EF7d4dcGQVcsG
	kAVyi7W4nb/VQDiVwDU5GITdUscqt9NIu7a1NIJ85tuEN0ya5sArDr65jPlqJs7RkWqOlpGsU+k
	pwyhAD9ah7g9/bHzdf30R3W+oQSca4TKowFu9ieymKJe0UfICqyOr/CQJ0pdgnapuIq9+XC3jy7
	OUKagoYLcZA5077OopjeqtHPY50jssP3vNIjVSlmr31MOi42wBVDvUNg
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr3159062a12.7.1797594485696;
        Fri, 18 Dec 2026 03:48:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3814084a12.7.2026.12.18.03.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:48:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Fri, 18 Dec 2026 12:48:05 +0100
Message-ID: <20261218114805.1395321-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
