Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506039;
	b=TwuDOT2mLRPLLegzpums2Ri3IZLF4w39say8LyRLovX9ECAsqke9ayLoWj6hx0K96eBH
	 dWuDpbn2av8gQSy8aLKLHnENBarcukWdvJMHIJ9pcGs9kaWXOStxGYiHQ4f1PAD3/6Jqs
	 ukmMhJ/Ixee/gWMwX7SmdTQifaQrE7PRIN3ayV6JRn658+J95R1FEBRuHsQ/I72OmONRd
	 kuL0HxjIQzzl6yLH/59xysWRCqWfehR+AUDsCtPxxHX1a+/+vkPkISBcGTCAgI5yMWqLi
	 RjWhPF1m1jyj/yz0yfGF47tcX//Cppf/Tft8ay5+NjC/5I3Y3jGrSJttMG1HmSSBPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
	b=OA4Vx4SOgoi+5GaFcdjtgBRHzdH71BlHB0bZG/039p4GMh2yv7nJdJsrZenbXh0+uaRz
	 iWpTr440vmIhU1PqEPPB898arMXNIcO3ugsq+LK5BCVlJqoykfNKHr1fd0KYbH39qEv0o
	 lcwTbHrAL4i4bdI7EAXPLumg2bszwojeSrnVzjkUYHnJu8B7frSojRbTnE7RTc46BYIJ9
	 khFB17BMKmJIrNxZrD81JA5pHdC7zRI3ZJDBgY+V2WjaDnUOzlvyApheMZHtwE23cad4n
	 5bJVugHXaLBepTaR63E97yLnWtt6BvhvmbALfoxTDOHtvgZGIyrdy6zSS3sJnebCqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E608A606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E608A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBB0Hf071913
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=; b=djk3nqOZ18KC6c/S
	v2s4chlUS5x/QfpgKujeGhou3HypqlJVhhaqYZDWjmr8XRe2MvValO6ahxBNFFMx
	afDoNge5Jr82C2vD9IynFYZPyHFb7vw7M0XPlDZSYJ+XGhwkVPU/snY0A3eLRX56
	a6kirK/hE7Gs1D+nch2jlSNvto3XYa7Qet2P020VlI8KqgREnG/a8bA+4BwSgBWP
	qTvHU6eax37LHUJ3XdWQLcnUwNyIOWKM2uGSCFMpvyGDsASmaKnnQe8MJvFgOA2c
	C4+Vf+S9YWGLnLhF6rQcpVt+G5fknsm2DlyrtaN08LUUlexXC0hbPJAsGuiG6HKC
	6NSaDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s03ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:13:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ca150e6f0so18998985a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506037; x=1798110837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=CCLQrDo8DUUjS1LnDtAKfrqOYL/bDE6DPUm2F7ieeRyWTBD34rRbEmHwTRyT0Ezlhw
         VG86IW9LYaxH80ZfjND1xDtMKKBFGee4f+Zx8ba9m9RnVu8ttT7KRBqu2VLFheaRurPV
         74OMqF7UTPTJsU19F9od5AjIQ0ZWvvvtbZjUB0Y8613cyr2Cjigz+m4DUHKr3qhJ4pIQ
         yk+MUrDQ0LVl+mx7aQVTMaqBfiU2TAVzU53yYDShCYxx3a3ZpQd0zV3w/hVxyUws90AS
         5aIR6UxqYmg2qWjQQ8jBKFqflcxBLGaJ2O+Ut+1qFt5PgkOyU2zvkfKAqffkWBnv3+hM
         qQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506037; x=1798110837;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=vZhP7ScxfJ4fV5O1FhkU1BGfacUpwL1+/bjpOn6DP9IYpTyNyCCG/OUPeaDV4AfNuh
         zlAoyDNjS32mmoguaqHVVU+ZgedCnn7x+7Lep2kbDtcxhJDBwMo2hlTvnRHasDoSOurf
         UdImg+DOag+5pIpZP6NdnBtC8qfM/hiOnkep8jZm6FC3XjhURAYGoARJJsVj4s9NAYqd
         MLyERWIn1ifd9gfvh1ubWZceLMN+7aKI8YDUUqEmBGbWyPhQ5j5AlFwDf777FwgUSOg5
         tuKDAm45339IFNrYa2m4z+s60hrEIV4VA27cgbHoOSaHACsGmzM/ObvYaMW9GK6FRIHx
         O0Ow==
X-Forwarded-Encrypted: i=1; AL+hErGd3BLl79jm8whKZuu47VlVVn6SN16Ms1ZNqKC/rquey5BtU2GS333uKzST0+rkSWlDJRXnqpf1XCUJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HiThfean3O8MYDA7UVATis6tNf4/wF3q72P0+kN5qg7BhHrV
	qrdwBiBv7Yip+wqiWYvy5yYhs57itBem5DquW1GNv5yqcAr0vVVB7gBtlvaO9UokyQqH+olPZJs
	7u0PZfv7txOWs38uKlL7DncB3peMA1KlKw79O1zIZ7VzSYSUu7tO3rSUaVvYELrsS
X-Gm-Gg: AZFdTZfemzUeySAfsAVRSmBmypVvEniRfx4uaujSQGAcmkApOfulwu7dNq1zoYoQ7v9
	P3OktJ3ZWYShCDTIj0acZg8GCA5YB2M5Zw+jYzKWLORR4e1RtvrrGrxiOA7XduGY8QovwRboGrt
	RYGP9I8RBS9fvi5x1sYxWfipnFvo08Osd9G8IZFcI6SfwgHn3uqoWRaVLsxPPzKVSqV3GDFeF9p
	BQY5g5v1VZezZtNya3PK85do6kBELIVmJRGao3gUKkh5jeQqRUXSNPNYE6w28gb60eQC2j4Pcuw
	h+Xml7a6qBchwPAME6N5zlbxQFJHkovOXojuGRj4YpDMmFzaYg24dD3vuAAXaRid+NGvrBFZIm9
	xjK4WenQwXYOkOldn3NeBWw+A6kmaq+PWB7wJOllbkrSZ1I26uXUYX6XjudDFgmcINkrzlg7rre
	XrgHU77Q==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260511285a.2.1797506037223;
        Thu, 17 Dec 2026 03:13:57 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260506185a.2.1797506036767;
        Thu, 17 Dec 2026 03:13:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm2757644a12.33.2026.12.17.03.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:55 -0800 (PST)
Message-ID: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:13:53 +0100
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aBO7h212dS5Ux06Rjvu_6uqp4m0z_lc4
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23c3f5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=GS9hGxBgXBVpQNT4ZgUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: aBO7h212dS5Ux06Rjvu_6uqp4m0z_lc4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX9HLCThWmmq3q
 XeqEyRLG7hE0QY4M5MUthE+dBI8nMUKLuSdCZ2JjRSNAxu+DGXzD8GWSo4YJdmQziSVQpCo4P7N
 b310ROAfoxo6lkRTLTAHjQbXBJtufAPVYCNYIKkWSQdqyBy5MDlioFHad5kVZ4qKJBlnxD4WbcL
 VfrvfB1YAV/qrr8NQOgksvlpYTZIUb9pC7fqAS9yrN9bsZ1fhOJHCyrCVWDIiQF0r7ClaiY/RkL
 5oHRJK9govAZH2IdZgs3Qw936OV9x09liSPAMkB+0xZXV82GPTE6y8WwJvEPJ9rh9OrkcJtiifD
 LjO9GhseopnR+730WwB+oJOXTwj0f0cR/pKb8ObMnN2MZTOvht1K4sLeuSAZtKvouBnqI33mT05
 LXTt85x9UjjIKBmf5IFfhlPhtqZRHAyfoNuyNQhRRU6XsdsS+dGt4f1NDLHLknrIaGfroZNMcfe
 TzbfFGf43y2IFCW6eyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX7Xq9ZA1pJ6uQ
 uvzjc/wNZ9F28S0lLv8TKEASWQ9lxcryDipHi/CVVP+xfv9M3TxgFnibrwGfKkfEBPvD3UmWI+L
 y8XSzkKtT5ND8OBW+AYqOS9HqnvHirc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 11/18/26 12:00 AM, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
> 
> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
> clocked and powered from GPUCC.

[...]


> +&gpu_0 {
> +	operating-points-v2 = <&gpu_opp_table_0>;
> +
> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "gfx-mem";
> +
> +	gpu_opp_table_0: opp-table {
> +		compatible = "operating-points-v2-adreno",
> +			     "operating-points-v2";
> +
> +		opp-468000000 {
> +			opp-hz = /bits/ 64 <468000000>;
> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
> +			opp-peak-kBps = <781250>;
> +		};

No speedbins?

Konrad
