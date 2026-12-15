Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324745;
	b=odTsIoaUSyGtkkrKcBLUoz4G506jWJGh8UaA636859yMQTgSWr9cvpD/wDoRzL4ErsYw
	 uiedNPotC65zPgYuPe9TtYwoUI/Ik8BWbcRRy6CBsC1k2zJh2OZyKdfrnDmkytTcFaEFG
	 JBsHOicBFDcMeuHCcX3gWY9pC9rsUdeqnZ1n0idWXtr7eEaH0Sz5kvm/DUdPgAlZU/if0
	 zpAvlrEgqCdjFYeLvtFtJmOamEPE8HQTYhdJJ6vK1uE+OfMzB2MwY40wOdO2rmz8rMQDA
	 G3L/BEgPbuxJggStEwgBvBLSGTj1SFNvmMcuOz3pLl8wTvvUs18S6Y9CsugbElMNJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
	b=vqagV8mAq51ipO5J+A+f71+2mqLrmSPqD6deXDlU7EopGSLvrCriYHKs/fwRDETNsGQD
	 rXaih24QTrA2dCSoQ1vTCkSKTli9vSHpXwZvlquglrPEzoKZvGWsaD6JVXBJBVz+minV9
	 h1xIm4YJ3nnvBuQEv6rjIRauY8AUN5j7CkoXAPI5GajsSTaseSwK7tcB1pxxBQWi6y1Dy
	 mFWkjKtq7Ep0ArISiALdRTWqlsU8VnLLfiSF0bNeyyQjS3zW5ihX0R/9DyEvBZ4hqIA6u
	 PT/5Vm1Jnzj97WHYiX8un4O9dGYe0yB7ORWnthoMrNr/JW/AnDUkZRCm2/Pqb14xpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BA6606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BA6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G6574125722
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=; b=DOT1rATc1S7js4NM
	UKuBAdQ9B1rrvMy5GVpQRY6a4830a3ISQsmyI2ybc38bTP85iVfUUfK5tk9cxRoc
	Ch2ax7qJBn1oBzz8+wyR7T8d+FUAIEHjlrdOpDRE+Cv1RWxB2Q81qvXTHfEvIqC1
	8m2nC48nqF3ujohDv11g7kWvtuT46qnpW9qKI5r2gf+PzH8hSizVdCTYo0nAGhoA
	vCRNEfC04plX+gXJjgCsUzqVb1hI9/7h61mNDhapPwDev/S6fpQ34/m8yBnm0hHS
	4wDNRrPWUhIrJHZZP700v7Fr1V59Rv7klu4bqB7FtKygR/wktKD2zKJ4UkFRKJUS
	GVZfEg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1r7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1264881cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324743; x=1797929543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=ihA08HwvAFAfTfxYKFKWcVUbeb79gHCsE1T+UXMwFKkL9EmmDhIEGlG1ueXzmSK4fa
         xQwD4XlN4V3UWHBLxvlP6mlp3Okb3JFEWhkjdi3KR6WuwTeJESK19QXlOXk6Qjs1UuDC
         bLRaOePdDMJRX8r3LKgnytB+ivq66GfsbR9UigXPWdaBXKi0IR53+buJjcG62RjXtNVc
         YKe44jhL1qLu9h/PUktoOdIukdQLH6mcby23+j6b8W0HqVlSZIAhL6dXm7cQnSug6/R+
         7OcRTuhm96leX8fJ5idVSSsaqZnvveHc2xyQoJVo7F4Vx6m2DA6YWsXmn6p30TLKSacD
         PmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324743; x=1797929543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=IrydEr3tDVpZMkl+8JzMDUMiwDcc1bdbJ/5Mi/K08FVf2SxdrewdjGsO/SbtL1Jkav
         I26AfWlDwFN4OXHF01OeObZk/2lMUfSfZUcNjE790mITw2addPjm0tP7/7lwLQIl0/G1
         6M4heL5AeBuR0N0hFzPClUEePeEwt+GnHDkUY20BcBKYuzLzQjPKIomBb+oarRjun73e
         /bRGsVikBc2Ue5aHkkQxPBwRZ25mlBPenppoHk1UTzGKmnMDOKZ7v2CPWi8i6HpiBe1u
         eNbtd93OoffrvP0MjQUZrOqOxeMA77PRXw5CKXbDqUl6WHcjrArBvGsyP36SMgFKeHzT
         ngqw==
X-Forwarded-Encrypted: i=1; AL+hErH7hDR7HfhM3PCvs/XHBjz9LPu5S6PylB6aKTRZZljZcSY209SGt6rqahTR72Y0bZfmvn9r/WN0Fgun@vger.kernel.org
X-Gm-Message-State: APuU4Z9FQQNv+gKrv4BCmnhivb8sXeFAhPHpvkR7oxD5BNp4VzoDidR7
	G4tBA/Y/g1To9qA8t57RwGR3uDxMTbAVv7W4y/NvPR31oszEIJ9K10+bbItdJEufos56EWSU02P
	8IubMTsLBeHLxknSo/s4BDVFzxi0rmTZe2KICCdMEvn1Vb879A8kaTk46A9rV5Dig
X-Gm-Gg: AZFdTZci6Du+lpaZZxezMwMsKXoJrPXibRnmCkHttTMSybxPVF8Hf6mBLaHKGB9T5fb
	ygadhMXpPqNGLLpwfxV4+9G+1kIXuT0iK1++kHfY+fapYO987AYcp7/7KQo3rlj4X8k8833E0th
	HfLyTrxSRbWr/f3+6XNATqan13Dbtea8dxRSKv24lMDKgIhiITeItDKMU+sAnlmklIDZA0PvCx3
	hHNAN5lOXyOOG46zbHsZvF+3eGI9z/2C/2DYqZd2DulPnC8VmTY3ExskdsFqOihyQK4X61piGB+
	kdB9IXtyEIjiuya7+UrkV27I5oyGiZ/KouhNPCdyt9GwtZZh0O7XkVcmTw+DA9RFJi2VSfo5YLD
	YNrryCCPXOAnG9taalhUjk4031yq1uW3K8ilTNrDPhoO/1nuMmhQvELMn0N+MaHM5HhWcpdM=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22819011cf.2.1797324742870;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818551cf.2.1797324742385;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm34892066b.7.2026.12.15.00.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:52:21 -0800 (PST)
Message-ID: <59c806da-2dfc-4aba-832d-baa455a7b95b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:52:18 +0100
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
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing software
 control select
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20ffc8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=AfndTa7sbLGRw6YUi0cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: DFk2NHDAZzix8cAZfMiKqWmK_PfGhySv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX603faRFAOb/G
 yb3WaQtdnIm97wqrA5yDD65ZxcS+8KZ0l18vKyM5t6Y1Upy8fMUsjQheEdC2pN0ILGIal6pK56i
 t0jHKkq/OjjM3jWu4PSwxfrNA6oxCbTt1uZFijTmWH9+JgR90Cg+vajJAvu2hk9jyKXbuNA7TZR
 VQyAdPzlccOY9wRuF3T4uBfLCFMi0j9ARQfX7WS6Frv1XBcqWq5AC4NvHL96JBXjm9Iu7YQi3xQ
 I//aFanuVyNKvgB+V6hManlEwpbhdsUMh+p6OwFMIqLu3UNhab/Bvr/ATm+yJWITgvQU/JALZ7L
 jhkdQjOwIKDePGNTn6Uj9gjHog15zJJWe7676V4EL5lKM0z0egWapriwI0sOSxprWjPWWmYpYD2
 WIjtj52jSmNzcnCynD5VRnMW4FumH5MdKRlMPePXpLfVpQIV6tS+MZG/fWBjGWP9KoURhYg5IPS
 zLyjvFOZ5/xJOdgjKQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX4gWrPQcns9t1
 0gSplPNOLAdQMOKBRDp7S1XEn/4z0lKagAyw5Wsujf+hz5xZcyvl0GiQAZHvsMwNnP7AHpCtNxC
 Ja+i7V8GRWXfD9vheGfi/jUxyLk6nmE=
X-Proofpoint-ORIG-GUID: DFk2NHDAZzix8cAZfMiKqWmK_PfGhySv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Charger should not touch OTG block registers now handled by the vbus
> driver. This change stops clearing OTG_EN_SRC_CFG_BIT (software control
> select).
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
