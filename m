Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343024;
	b=vtVcB904gBqx2MgXx7SHp7eNt55ML1G81EuyD8b/GRPOyby5ywohx15oaJjMZ1D3gyC4
	 NuzM0YrteOoCJq3RLfbHSUaE6snKjsLBwQtuCuJ/eHu+dPuxHe4xhbgeJTyCNqN8eqST0
	 vu30+yomOcQHswwaV9okssd82ZSEatFvpu3vXUVlB+QRNq6okZjg7X8aIR1DD6saBwqyK
	 KYncPsEwdhEQoL/JbOmE3UdidW89ybKlD0KkAUKFUq6xW2PKxbBSAlSM0NPXtMvaGvk0p
	 pB5Q5mWFsX72WjuMn/26cwv4NVgt0uMaLry/qtD22vSZOD2e/9cV59tsQ919VtYSiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
	b=WCuORUsNeh6yhVPSltgDZeArYxMWnT/xFwE52gBMC0QDps3RHv4SzYUJcziwjzE68IPW
	 nfk7+3caVANG0ILUYWPLxolv+usf4cP2NPZ8QNHfx4hLu7lvV4mcrg85p9X1zNHv6rIiz
	 uId1G1RYSYr1VwHIppFcLTFlMj9BTZBKbl8MHZ1gVIo0QSYwzB8iesS7vWWlfpYVfmgZH
	 TsdfLrXjI1NLuXJhw9aHnAx72lTEMqqcRxqZX1kHiLZvwgQQNAKVJRiVyv1dyElDxQwuI
	 D0q7e7jwKWoZAtSkLTtoBzKckBXwBNQWkdG+yJBcaybbJbZEjnlzZV8Ed0APQ90sD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BB8606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tcE3493832
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=; b=JGiYAxeUSTcUD2Lz
	ep1kWjyn+0OWe9F09ZZCnynHdC3VwHSuWfcWgcI6+LdR1lXefFgBMdNRw32+/ks5
	ghqUCm5iirc8cI2AKFh6pBSDXH3kwJY4MJUCPg7M7uyTx72NWi8VSRwjT3Njrbo1
	IIvNt6HsOBToK+HpsPTEzwGNFC7VYlDo03z1YjPHjmhPPXnjs0L7u9G7OjOpu8Ip
	nhP34LW/Rm0pYHx1YoMEKLgHG6RFrNAKVvnKapnE1dyBcyM6AEkagHUsEUmswZZ3
	cduvQW9CDN2No/u07cJP1A+XGN+bzgeY/yRcOCv7U0DXCHKAzqJXdwcQBhQ7mPCk
	tOW7TA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaaqsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so1620091cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343022; x=1797947822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=GUYhqqxB+TyUvBTqG9/RO4FfFhSjR2T9v3sjUye7fgfirqHGZTNGMaBIoeYYq0m8uh
         9n0q5RN+V2gkmAp36q8O6WmpRASrNKIbpYxtAyqhBU4gZFXRu+Kzw+sPy6D8DEei8xcB
         9BxgIbH2TApkwyKGe/BArojO+Hnq8+sGIWHiKvouJCfX61Mh5Cr4ELRhyBIxqJfmBg3/
         1rwJT73wYC9w47nnj1rDMamdLFH7rCr+8PZBR+3lowkZ56xaezGQgTnEbZrm8gOnLC2K
         T850xfavs4JuB+ogBRYpFzMZZYthAujl4lf3/4XsT5x6wIkglOZNRAx34L9vLOs9fU3v
         54Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343022; x=1797947822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=uQ0dofChHI+XCiYZcuGSE28WostWWYfJYmSa58nEwEHT2gBQ8q/jg9GrD/Ab1MVuOy
         ReG6NVJbcCPcnhFL6nH+xuxfr/uixcUoymEPhrzhiWPoOaVmgpj8aBZRQfKIvMZBhR/W
         i41MN5wYqQUX9aPafgcwioTM3fXjeKvbz7naxVFdAdOIAs0J+rHdTR2LpkLjI9rJQT/n
         rJOoSivUD5q9+rgOnIiHmH4/lyrIGROR9v2TsMh+aYClKM2F06WAN+DITZkQMp4YEXiR
         n2vlY73iHSjIWdQAe/qLV9h8a9DouEHmzfptfFME9ZbbeEzQEumnJg2Pgf/vFybLoFIk
         wU2A==
X-Forwarded-Encrypted: i=1; AL+hErFzJoK6l+aGJY28e2gPSKNMiLSeel0tnj8MzJzlJHC/Z9Pw3GBRa3KIiFu5aTqHKDAeI3TZzOnT5CpG@vger.kernel.org
X-Gm-Message-State: AB4q+uEqGY/fGfZguQ6uNRtp6xMJBQWdJe1iQf1ehrfrJWqgdohVQPCs
	2O9o8guWxslGKnaG9xFC0ErLwcb2zHrOqj/uc0pHogR0d5X9yauVaURkmXD1VMbgaYSu96t/bok
	EJfSXqLa0W5RCfBwNzb4t0NvnO85WwGmp0smxs3pDCpDHsudGyLyz3zE2t8DWhbyR
X-Gm-Gg: AZFdTZcjE4xmgJYwACuNuz2eVHFTqPsElVTJuv8KIjpnlMPk2UxDPDFT1XZhiKvp3j8
	aBhdNkhOUF2tZAAWJrZNtYu3q6E/xdT8izSifok8N5CKPXBUI23Adm02IuEOr7ST/WiabhoUtFO
	bWuk1oX/FmPmZ1rGtvqurISknHzbP7rkNjkGUJE6guX2V5lA+sddnV9t1HsslTJkf/1Sj5ma145
	N5q/LV02Z1QPTcVnVveuuBmvPZQQQygpeZWiHXhabwARZC+vyaidkupQkea0dTchOJ7Yqj8XnO7
	ifFD8pVf+l0GZ231suJjHEp0Cd2cgiGiMMlu6w6Bl4gGZZZ7bKN3RAszljbkcDRAag4oP9fNj6q
	ULbSeydHsSw4AaxZ0Q2/MMQUR5lVbHmcqun8q2zvsY1QzDV7kkGKld6cHPl/FtG31urL7bf4=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556681cf.2.1797343022168;
        Tue, 15 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556111cf.2.1797343021710;
        Tue, 15 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed80sm64907766b.40.2026.12.15.05.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <f8fe91ae-45a9-423c-9c4e-ab00357d5a6b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:56 +0100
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
Subject: Re: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX422ZP6QcjJEY
 BdD7kCXKXVdGG+LH6alxJn4UCpMsBaNvxYkvGt1ouJMTjkoXGaVZmFx7N1z2UUMNzoslBRhpkF7
 k43Rzhyyw1WAH6KHRDtKTZib+gMXJi8=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21472f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=j7bSIOAXblkTJh34fMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: opN-VvCrh3UtbUXmk0rS2XLXS0_xrpsz
X-Proofpoint-GUID: opN-VvCrh3UtbUXmk0rS2XLXS0_xrpsz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX74yuGjQLTFpj
 d763N8rJD9r6raQsazggoguCSfP2jY/PryLFF8r6wMNAJFBbYCI8uQ71Pq+r4bz8wNzYJS2tdG4
 g83NkzrvPIsxZqoNHQfm4tO+ibSFqelw3RT3e0pn76VUuqlxvyMBh7IxnBzk9ssimLrhsPkAtXw
 oPgUgPYqEK+ClDjz6pYdB93cZlghtF5XNazgIPgqP9vOsiXgcI4veCiqA2GCsN2jKGn/3TPNmRD
 61+WLxw7QlUHzZGF0IAl5i6UD+4nNpDdlTBYb0nY4WqmJ8YbxuNLviM8mVigm3VyZu0Xuy/QXMx
 RimfPGkuYR86ODYkis/VMMIhlug6YIXDTX0sJcJcAkSqFMFVTnrVa4dbs7+BZ86bAW4R71R3tRD
 2yQ82DRWueHMPbVcVodOcPfYc8bYM/yQGCBNhGWCxGzFIEhG5W7TwDg1n+O57meXleSZ4a27wQI
 h/nY+1MZ/PJkSqYBfYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
> 0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
> are inaccessible to the kernel, so the reads cause a synchronous
> external abort.
> 
> Remove this range from hawi_gmucx_registers and update its register
> count to avoid the faulting reads during capture.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

I hope whatever generates this file was taught that fact?

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
