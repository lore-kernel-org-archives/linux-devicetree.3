Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265000;
	b=3YZAPlH45Wc0FnytdviQQCAhCz2yJvRvjsFK9aUmnHGpbBOTYQ4bX2K0stgPttLu2L5Q
	 YOqm7vHOg1Qs0Z5pBneyEHLzErjpV3W+u5PXlHErNaVuy+sJTDb+zTlKkfSGqWaKkYyxP
	 0rXI+KYSi+K38N1VrOpK+m9bjzeMWoANXOjr/yHAFATsoq7/ePl1gAGd9S5xymx6w7OBc
	 JcnI0e7z63mJS1z9KntCkbRaA0DHJwBgcDGlzl1AMNaanSDNeg5cehnyTZRZSxcXQeKS/
	 dFFo+6aivyDzMk3Z656DaFMbkyxE6kIlIErm4VxtCX8lRJIXpbsIGxcWNSMmVWM7qpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
	b=NKzUixe9G2CYgo3U6lPFBo1KOvWN3aEIC9j5KO6iGISU5+j7oUjUSt1ch9yb1Tp/mwMx
	 Nv9YZ5/PPQH53wxO/OrBIJ2OTesiCe0ZMhMEIfylQ333esxWdmI07Vh47KyvxHWrvksWU
	 KvNvy+vaVd1ZRyqkig9h5UjumlvvfcJtf+6WnGW2saNJxr0oiLZJLRJGHn6p0QRgRLVl1
	 KKLnv56PS42xackAXvORQjKgFFFqTs6GTUNTCUk5ECgktaeVmo5Xorw+L5kNH/nUKpXSv
	 zRM3RNbf7wsdglmg0ALqwH7Rn9uc7tOO7t3KwjakBmdyvYdLrJhZeFFea1Fc13C6DdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE99606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE99606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so656543866b.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797264993; x=1797869793; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=Ir5BgR9AWqbwa7zroxrcSkLnq3P2Wf1PBMFqBJGqFQqvf9VjqFXziNHG5alP7vBy9X
         88q5vm8DfYnEt9QbQLdhBLuWWN9MqjWBrsu19ver1PNpJz9qP9vkcPyMcV7VDFCh+EkM
         bRNk+gTIY8yc1y0a0SlRQZq/NycXZ/HAqgWgHwHN/L87yDBK8NhdckVcAircYtL7XfzN
         bKL7vqV377uhljCfQ4kuKAf51dCeGJUz808VZEWJ7b5drLUi5A6QSdsGeVVb5ayknB3B
         XnuhYNBWXJiBfNovvPyESTQ9NJ5o3mBIdiqsyLj/lCFDEWwSlIRmkyzVuFzA9PNjXYJv
         0oBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264993; x=1797869793;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=P+x39epBtVkWXpggiCoSBUUXxNXFTlo/7xQBWYSdgCEwjMDFL5d5PfaA5Luu1HRXcd
         YC5lTFRIyCRjWPtiESga9SJ1ZgQA87Nzws7coByfbyiG5j4itcUwm7U7x4IP/Uf+RLjc
         8xsqcTMGCBMdrL8qhgs/XXAT6IN/YGwfjc2hqAxoDAptSgdZyRx4TMZuo7cCFZPcTanT
         BKqnViTWYCsiidha4nRsrOnolxN1y+rw6i5hhHG5A+RbUnaEjZRrFVPsLpETywparTq1
         sSw3Bb1oOozaVY7BDAbLTvPkPXzeDA3ESfoF+TeMT8xPpgww4ThxWiJDnjuYRpJv7uSx
         f1gg==
X-Forwarded-Encrypted: i=1; AL+hErH7/SESanv5Pp8FwSsPUBBIuipivrORBjFjV31oVuaU6rV8sS8/P/Rs2K3DVIedZ0eXiy09bm8BKDJ/@vger.kernel.org
X-Gm-Message-State: APuU4Z82S2Att1PUDvhZfOPIcesn/P8i3thLouYSIv360ymorFTMpFsu
	PVpkyoJ7K5vZ3k9m6fp8a99PuUR7xXQyj09UiAcWZsEn08tapxyCU0JoSYM8mR+njiA=
X-Gm-Gg: AZFdTZdMW2enEtvIx5zWVARCvkAKlLO3fsZ9oPJW1ylJjuFerPeGslDRu6wAd7x0T7C
	ozCb+toWrSJ96g7XIMv8c4vNKQUx/S+TOYGm6pRoCBDmnbodWl2q9QXMaTU+Z4R5WKKohCdZlyO
	TxtOSuJAiuYrjk9Y3FuTm1+heelza8D6W8wXrprY3H9hM2x/inIW7n4BsFvrFPAqggZrygEvYzz
	pl2EDBui6iyl1j/qnOiedmEmVQEdBID407la/Otf2fX9K0spO9fm36su106oUaxfAjQsxbFWqdf
	ZfUW5tAnRs0K17BtADb5RfJGPAGa8mrPTHYpPex4hUM1G0kY0WBqI381yow6bULXzCJ+zzf48RE
	D/BiniV7NIn+qpN0mYYdxdtjMGCilRdMXyK/uuXbYBwSaGIS3kRBXq7ShR4gCvi3aBaWrBQd+P+
	kBRciTlH0hRQqJfCGKohFjTAgs4Yj9I7KXzEvo1B1BguO68Ygf+Qyi/tp116OCLdz7MMFqNZMw8
	RQOSq35/jqVfgDeFeRlcm3VphMWd1CNxEeHHi9kRhfir+mYvDL38Pj7ftSUgz6K/7m9wY8ZSci0
	edYmDlnFCVeYt/nMtZ1KNC8Y21aepTpvfMRe32rGKsc6Zzz2byg3hGVOyAKRvIe92ftHz01Zovf
	8ew2edvISleIw1giB42c=
X-Received: by 2002:a17:907:1c84:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55f38642cfmr433787166b.13.1797264993302;
        Mon, 14 Dec 2026 08:16:33 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm198621166b.72.2026.12.14.08.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:16:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:16:32 +0100
Message-Id: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel
 (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
In-Reply-To: <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>

On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>
>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>
> Hi Dmitry,
>
> sorry to barge in but I just wanted to let you know that I=C2=A0
> gave this series a try on the Motorola Moto X 2014 (victara,
> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
> GENPD_FLAG_NO_STAY_ON".
>
> Display (command mode panel) works through the MDP IOMMU. The GPU
> works too: the Sailfish OS compositor renders on freedreno (Mesa
> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
> on FP2. I tried 3D acceleration, and it works without issues.

Could you please share your kernel branch, .config and kernel cmdline?

Even trying on exactly v7.3-rc7 with the changes I hit the same issue

[   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 20/12
(and then many many kernel errors on screen, but USB is already dead
apparently)

I'm essentially on a branch with these commits:


* ARM: dts: qcom: msm8974: add MDSS reset
* clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON

* dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
* iommu: arm-smmu: add global register definitions used by the QSMMU
* iommu: qcom_iommu: extract context bank programming into a helper
* iommu: qcom_iommu: support the short-descriptor pagetable format
* iommu: qcom_iommu: handle the SMMU global register space
* iommu: qcom_iommu: support non-TZ-managed instances
* iommu: qcom_iommu: restore context bank state after power collapse
* iommu: qcom_iommu: halt the micro-MMU while programming context banks
* iommu: qcom_iommu: allow faulting transactions to terminate
* iommu: qcom_iommu: program BFP (prefetch) settings
* iommu: qcom_iommu: add the MSM8974 instances
* ARM: dts: qcom: msm8974: add the IOMMUs

Kernel cmdline being "cma=3D256m console=3Dtty0"

@Dmitry: I still need to try your suggestion... didn't have much time
for this platform lately :(

Regards
Luca

>
> Hope that helps!
>
> Thanks,
> Micha=C5=82


