Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265452;
	b=tNLgpLWLE1mFQG5MNFo0++uKPPzbK86AKPmNNkQR5PD4G0l7X2IP+KvQCCf6eUl7ND2g
	 K39rGlEw1+xR751zj+vIPJk7xprFDUh27BBEb6cORfguGhsjPzIiUwBSReCpah4DaOT3F
	 79s4PXVrhgee1Rft1aNfMRKQ4vbpTxednkrzPQl1OxHihUm37NGHLRbd0H3AM8RE9VaCq
	 0HnlPaRCW45U5H0DYHBnPaclkxgJ3/4/jGxZRG4ORBpceyxpo0SZSsYzdGUzcxhqGK6Iq
	 F+vns1B6woQGZa1js0VTEbBMsb7MYhpOeGrzDWIbuMKVUjWT+GoSSrf+swOFW52y38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
	b=l9n3QSNt5/huKlAfIwCgHSJztNQiP8/jGVAPn1iKVCs4chLy3ZNP4CvXBilK0UY0+SWQ
	 GDHAt1eeH0B+AZGZophRS0s2bP+mfx1y0gyGqAEEU49NDBHJr3jTEJjEW7A6kv9KEawSr
	 FyW2msepmA1z6rG4wagnmruIODBOA04aJwgM51RGVP5cldFnckRPyB/0j1wLjx7a49TXH
	 fn8lODLeN5aFR95Qv4JbaHXvcs0E2+QyYGjts895DTAy68rvkptHpZXsyvnn6doaQAyM/
	 gGb0uCaVddupGi1BGj1o778enJ0irl4xTMeYYDHbP/m8M8tqu3sZsmlzFWA4WhhHnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jYc5I/1k";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20ED606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYc5I/1k
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2884716e87.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265450; x=1797870250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=jYc5I/1kfM+EjtnSUynLv4J9by7UsgkT0v1xkKFxXVFZRoMHq7vUprDk/WjoyZq0wK
         1GukB+smjyIoAz5U90qp9NxvRsDOJLTpCzt90mtvI2ELmWKmAZ5Zft+jvPilwZAI+kh7
         RlKDpJ7B8uIvePtC1AuihrcZx9LyKAqRkKBWC+8b8KgB4/knEHGfLTZALOXanLkXjh6G
         ggUqgUXoZ1oeRuuRUJiRqsb9oh6RXaNWdg1dT14ZHDzNkt6SpKtk9r1Wpcd9qp06deEU
         iPn29eTl6jhG7iZjeNohpwM5yha276W4Zd+kvejcEnT4Sdp+ZH+EJqNonwmJMxVpjbH8
         HyEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265450; x=1797870250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=jTLBrfBiheENizXRnJLMsrkqZbkjrGDoph0a7TxInHH+DYSPaE9INkpd2yMGRMQbVe
         lj2Q2D8Q10yKAAbd3hUqYg1O5/mEStKLyfWAZ0ZMuTP2J+iRS6MO8H4ynXWI8ywCcgPA
         qUlb8JrpVqOxIMktV55qbnhdhhNw8DvZsIIkgH529NqANlNG8H1DlAgE8y7gDj0/orN4
         6NS+KYhsVJtnc3adv6rtqRSo5IlQpe2mLkq2szgOJU3ckgHP+1a226xLdwXNXbKGu8cx
         ar5h05grfrEpPtqRpTcLl9fNjalmsg/EzOiXIa2Kus08xHPZbDT1vd63/qkHRKG/yhCw
         viIw==
X-Forwarded-Encrypted: i=1; AL+hErF5M66RMsKi2x5W4gI4e1Fk4IArsam0XsFQubsEORFP5OBt7XL3ZyHRM0sFllRFjoOXDQdC0/cr4eOL@vger.kernel.org
X-Gm-Message-State: AB4q+uEVbu+fdw+IUf5YwRtII5u1nn2P4SzjGWSU3Q2YrH8OW1tPXG1f
	mXqOcsLw7Do4qufnxSo2zz0o66yHz9isRnl+kMXy2iUHGq10mhB2O/uI
X-Gm-Gg: AZFdTZfvRKAT5ENAaAyxKRaik1FiXVkn+9G1Fzba3Pd/o1GF+vV64CPA6CqNI36atwZ
	3YnQyBrb3zZKpyuSwr0FAExR1hK6xE1JJrnZ6Z7NYEZ/uFXEkWz1fnQVOyjjjHuFo6+0koHrX8A
	W+/FE0tT6f9HepHwRGVl+Ry/0cd32PINVGN4m6k2nzoj+cYdNaHw0ruyRAK2qPGZ4JCek2tvHop
	zo+d/1XNa9gKWDbo4qu5wbt+vAbL8V9ybvT7DDiRrU58AFS6WzseoqpzcxTd12tGYpPrDlN36xA
	dyWTw3eeA06VBJQRnmg5MjmeI8t+v9crSRslC8vTwiUiksrjQ5eKvq/6AGcTXxP9tA26F8E5BGE
	UompMjaD241styNtwu/YboJxGuGPEFC+fNosva9VeAtSVUJNLC6neCdvpJambykBnNdktlCirQv
	wJc7gLZKQ/fQKAZoFV3psyZ6KdPUzujgd+GOFSYzQRCX9GDRLuQ3aXFO3UeRkfUf7K6hA0X8Ahd
	KIYmBI3owvyErVs3Q8vXcdTfZbSGaN1y7+X7w6f41P8rO8LPNBDWL7XHetLHm1TwjKpaTm8UrZM
	uQg9lodrAwo8eVlMgk/k3GiHMzvJOex4PAzKbPf7Tn4=
X-Received: by 2002:a05:6512:b1d:b0:5c3:a100:52ff with SMTP id 2adb3069b0e04-5c51892096bmr1949046e87.26.1797265449590;
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Received: from [192.168.69.3] ([91.189.216.255])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd1277sm1457584e87.54.2026.12.14.08.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Message-ID: <e995f56b-cd5b-42f2-9b4c-55be538758c8@gmail.com>
Date: Mon, 14 Dec 2026 17:24:07 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Language: pl-PL, en-US
From: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 14/12/2026 17:16, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to drain ringbuffer 0 rptr/wptr = 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=256m console=tty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(
>
> Regards
> Luca
>
>> Hope that helps!
>>
>> Thanks,
>> Michał

Please bear in mind that my changes are entirely vibe coded because I'm 
way too stupid for this :) But hope it helps 
https://github.com/VerdandiTeam/victara-mainline-linux/tree/victara-7.3.3

Best regards
Michał


