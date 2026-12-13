Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201360;
	b=RPSTPWhn4H1ve/Z+9n2ZzS+34PN6Tyd7VBXweZQUN+0CTwyi8k14nwjf+JK6ADQLVvvp
	 2lwlJf9IbtcPMPOh+rJaIbSW5GTbgfcPMORXDdL0fphD/rZyCYFEwjIm21qWQZjPTijui
	 U8CSl8pvVFn72UFEsnXrAr8V7A7Kfv2+nlczLNicPR9R0H5hWzehXdTT15xob5jH+a3ok
	 edT6h+TJTBIVIvRIvkavg109Em9Nu4pTUfJoVN7F89Ur5vg+DIaxASU/x4lm6FlN4emMd
	 JAYX1jCRoltdnnbkdjKgcaoQtobytkssyzCmbkziE1w5ksy4El8g9nqguiwOQaCpidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
	b=qMijkgSKLkyDRAfT6szslFSbu5/VHcyQQtvudA+6SY4L2RpuFmuWLdKLJlFsvmeerIWw
	 Fl3TPcTGX06puXlyQEM/62X2nVG+ewY1Toc54mHgm/YrUVHBOqTGSSOzc4qQOjjK0ZbgD
	 F0j07aRcMyFFX4Kbp+9xUGX6iUqapwotNkQxNoIMPPYaeMcQCa8HM/3n41Ot0IxWesYfH
	 nXVTR5WOZm5IpAy6jPR7st1iAcaVpA6n7NxXqkf4Dtl0nyhadShA5uM0nT1PnRStnxXBe
	 NlN8O9OsebwvzQcvxzEOPv5xBeJh+Wyp8LG5rbszQD0FFAE5nGW6XSO28KUNPovlGKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964BF606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1806618e87.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201359; x=1797806159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=l0rciV5c9+MLWaH3wGJuFqEEAABuy21v0YmLpjcej+Leu84SVebPLnCPxIpYb1Ngc7
         JO6ocCg6mgb0GavwU3XOqEPjRf2OIIgP3KaS/TM63c1Hvluk8PxGNWR6FvwOr2IYyrhP
         tPHIADh0YhO8EzVWLgCW847yUy1/ruFtXZb65PdHnRSfWfJn5n95GSbBu02J8FC2fsfZ
         MyHGVMJQ528pMg9urSCEBXvN2YTK76/cBZRSHl+NGKIwog6NHm/x+gvHMpvkdl4FYQyl
         3eUqQ4LYedMyk9xL4um7uqyVuy8l5y9wB94UTPdQVpBMGKaUGoQ87qt5Q9FGZXr2thdQ
         krJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201359; x=1797806159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=ctOr028Ok0IPCYlN+45eGLYT8knAgG4Q3qK6oQRJodUAlB2Au1hQ2lubWuEc1rd0X3
         IhFMiYguUjT6APjKk+r92jbqLSfptQ+6BsW/atCUkWkcR32/OxopS035tXqkhQ/8ulV6
         xC+lqskRibUb8+eNaB3BRUCMlWFdV7C0T9FpGWfZgp/2Ynhd/xdgIZ8LOQXumO4IhmuA
         5XLf31oK0G+Zd7oD4b5OcKtTudozNEKHL1kl2sU+UgBSLTgeRTNlJpmK+RmtDZlK107s
         MCr0Q5Xb+DRYZsgsyVFQk2MpYliaiD7CHQA2iKgyRS3QeGK2Pw8JVt5QIUYSlwPp3dCS
         r99A==
X-Forwarded-Encrypted: i=1; AL+hErELh9lB7ZEaNwwfwO2TyW2/2byzbIRscjLpYFAuVUnhybq5UKDCizj1NtUQJQ1pMVcIpz0sEQcPlfDl@vger.kernel.org
X-Gm-Message-State: AB4q+uEKCpTKamj7aBR1w/soWqMJH1P/YWG2auai7+vSPte6A39KJKbB
	DXmAgz7v6zCKzsUfCL8RozJJZuLvkKxBiohBQ73ZzkX0K7R9JojAJDb1
X-Gm-Gg: AZFdTZdDuEkPxD3f8TxuqSrxphcHQQItjXmPA91m0L4hVywkyqLtV09lCkcF0/FANIw
	DSEzH+wW/3VJg1bVBGXTIFd+hCbcpCtuQfFYWSzn+Ht8jRJMtUbWRlXXHKIKvnLl+VIt2r/imBP
	R48X+lwM3Z18sOcfRR80pKOO4D1C8pKDMFRcIASDpzqrHOGMqNnPlTt5uA5n010BQ9IKFSduZsz
	hrIy163065QggrNW1Nvz38VBUAuJ8jQ8xwJ1qcJgCBcgiiLEFxCtIfcv78P+OYkE+xg9oS+V0OJ
	Cg7gNkaQHnR6EX2TMEHsSDhIckNwi0gl5d99bO7PzOP6E92LLCPIGhtBnN8SPNELGkTSweoj5Rs
	a30B16HD30ChOBn7tWgtAaXraTwrwttoluHG6RmNjOj8IrS5agH/IJv/vA/NMPNDyQQu2URDeB4
	Qy1+ZP7iqkKxt8TRHreqhn+J3p15+ChGguzA/A5SRfE8jO6RjVNa+hSdz61GAose52isE4ZzfQC
	k2imhstNHOOEVyKaioQfFRhpAewGWhBT60QnxGvBDP5oi3Q25d5WX549gg5z/gvYUPlLgi6XVu2
	dcx63WUQFMC07QOB03veiv2y0FhAqrAG+4QIFM63lxN/6LbqQNB45ABPEcX4Z7YqUaDdoc+ZC/o
	KhkVGR89mc5FRO65YTPDDZfSCBz/WqiB+sU9jzkyp03+tkhnCNSZsRgQfPSwDM7bXF24ZSr+4Ev
	L19x74dSAPqk8wsEN2abewQQflVxXZFRTF/eqUeeGgH3JPRiOw8a8k
X-Received: by 2002:a05:6512:3e16:b0:5c3:a5e2:e7f3 with SMTP id 2adb3069b0e04-5c51895094fmr1112640e87.36.1797201358435;
        Sun, 13 Dec 2026 14:35:58 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf9710sm6109971fa.8.2026.12.13.14.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:35:57 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Richard Acayan <mailingradian@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 0/2] SDM670 Basic SoC thermal zones
Date: Mon, 14 Dec 2026 00:35:53 +0200
Message-ID: <20261213223553.616046-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260330165237.101045-1-mailingradian@gmail.com>
References: <20260330165237.101045-1-mailingradian@gmail.com>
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

On Mon, Mar 30, 2026 at 12:52:35PM -0400, Richard Acayan wrote:
> This adds support for the thermal sensor, for thermal-based CPU
> throttling via LMh, and for thermal zones.

Tested on a Xiaomi Mi 9 SE (SDM712) with sdm670-mainline 7.3.7. The
TSENS zones read sensible values and both LMh instances probe.

To see LMh at work without heating the phone to 95 C, I lowered the LMh
thresholds in a test DT to 55/69.5/70 C (arm/low/high) and kept all 8
CPUs busy for 5 minutes. The gold cluster reached 70 C after about 20 s
and then stayed at 69-71 C for the whole run; the silver cluster peaked
at 68 C. With the default thresholds, the same load takes the CPUs from
47 to 86 C in 3 minutes.

One thing the series leaves out: the cpufreq_hw node doesn't take the
LMh interrupts, the way sdm845.dtsi does with

	interrupts-extended = <&lmh_cluster0 0>, <&lmh_cluster1 0>;

LMh throttles without it as well (the temperature plateau was the same
in both runs), but Linux doesn't see it: cpuinfo_cur_freq of policy6
stayed at 2304000 and the LMh interrupt never fired. With the property
added, dcvsh-irq-0 and dcvsh-irq-6 are registered, the interrupt fires
when throttling starts, and cpuinfo_cur_freq follows the LMh limit
(1958400-2016000 on the gold cluster in this test), going back up
within seconds after the load stops.

A side effect I noticed with the property added: the unthrottled LMh
vote at 0x704 reads 156, so the driver reports 2995200 kHz, and
cpufreq_policy_online() logs "Running at unlisted initial frequency:
2995200 kHz" once for each cluster at boot. Nothing else changed.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE
