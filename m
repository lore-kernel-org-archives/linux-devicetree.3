Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=sXbaTe5+SsXA2bO3PqasxT+2BR5/3+JqQEgnyN7VmsjEsxC5XcXkRHd4S9B4K9BrX7+W
	 uJATyB9XRJ4fT06O4/qK4O/J6cJkoimWuak+RsEBjkGQr2LqKYWQGzddW80AikaX9rNax
	 g/eDJc3NJLp3tgaoJ0FFup+T0/ezSWoDI8dJnLvITanAVyM2hzoEanDoca6XrQ7I8pOIF
	 vNORQ1EpXS+Rd+yWySrqeo4OrclEBlbk2irjS/l8Rr7UMabL4BgS/yMw7Uiap3Ztn7Ftf
	 MEgJ089S04bCdanaJsNBETeRFouLt81U/kr+eT2Sh1d9tox/hZjpCSjGwa5NDxP0xWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=GE4dpeVFWTzmf5EARf6uw2guA69u9QXFKTWLJQsd+S3h8vdfPXiZFZUgq6swZSsbVhqy
	 sxgfXEbuBjLKMi8VrlLsmrqR+IspzzaEYx4bIpemB2hVKBrxXlIDylMr/ueneHOJMY8eq
	 SaVfI98qwzC4fIIzanccCiDVWALqfInxk8OWZNm2IpLWnrYzoL18SAIwzkV0TmzutZEaW
	 pfF4s4H+3+veA9RZN4/5RWz3nDLxbaYa5WsxHLKSoT1RlrdREPqgQFLJJe23wCoQ/pug1
	 wpAlQBmLAr53hZh/xbkilper6rRWvkTFJQqiPqgYTJo5gZhT0ApogU/OyJHDONAiKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90432606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90432606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9FPq92763117
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbd0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560292e4c75so13347631cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=KyY14D1FH3NCcudne7YO06aoQrpOhBOUnurFKC5989erMglGGP9gCGa4dJVe4Do5q5
         ZbnPu/jdbXVzgC1taqLNOsXhcKbLkv1AbavZQlqbjTOu7DUwiYIi3/rupEqHja5ob/yP
         vDgN7grz9ZNWK2kWsX33yE9jX3O9Kjuoqi/TGKj+lKhFP9oO1hU3p0vWWewfxCS7gBN5
         fWMRMtxgKeBFMLprPLyZibNNIPrHwvn/HRAA5X3131pbJTnicHjsA9dT7jGa2jxg4M/g
         sEl8vSEkb2l3NP2c8MWHhOfi+g2DF+EUfYpGnCokjgfBxj5pOFXyoQ8P8IjODMzxY6DM
         lbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=zEmnsIlrfAdkKAXux8gDM6jtfC87MDml1DFt1ikFiopR/MnryS5/Bz3Uz+C2AIYS9q
         2RY+wK1l7AyVv4FHJmfeRcf7e+zqWvc34WsI6uxaktUdY9izQND2Gk4e4kw69bE38Mkw
         qfVxw0+NiKUp9UHNXr5BBUAaXZ02caYUBbgOdu3ND4vJAbVvxOTeSlTQzYDln6TZlaIy
         FODKbB/1GdyHf+5GbK6H8iK7RIqazMYqg5queozOydZmgkYqYPpIW7LpykfVWZxicx/W
         35Y75cggOI+P89iGB9X99XN2/8UMqffJyvoEmKvKDOXexXiXY2RXSPvsb6II0zvUut48
         f+zg==
X-Forwarded-Encrypted: i=1; AL+hErG2IeyzH8w7T1fUGA5qIr9T5zeeCrU/0P+subg2pPO4Ax6o7QTj+Ct7hi5vdEC8PmLLNMrMgL9rG7wr@vger.kernel.org
X-Gm-Message-State: AB4q+uFz58kZOIL8/P7xdgfh0gkfcOM0fTWB8HAr0Q/fMqbofvk0Sl0w
	DuSl1zBfTF0RdrqZR8q68uo3OqyyBA5WbZxlS0Qu4kxnnkzYKpPMDdhsBeg2EVBdwSDEp1qtVlu
	S2V3T0v16S90grWOnFHbwzIcpAalFmXfZAoKR4Ti6/mHLY6Ir+urfozJxSz7jiknD
X-Gm-Gg: AZFdTZcpuPPQZHV4c2aV/eH54qpUlfXxfOBhJOsF6LDLsasZIibns+gcPUskM9yrP0c
	bATrouVZUGIqLSFM9VMOBtYyLIXKJmg7m/C2Aun3BU9z6qYI1J6eAHUFgpt0MaWqbnfcWgFGEPg
	2BdajDg5VNfPcysIEG2zxG3p6Qf7oij3Zy+dKqsGSKaWL+R2sM0WnPsYhaMuG+eVX/n9oNAQMLl
	5F1oOUMfve/8G86Ciw3yKI1oOCiJUZGb3RiWMixQ4EwOGfulGYfxWOxUPi+cbZr4/u8zUB5WsOC
	SWc8cKc30IBg7oz4adVOBhhmQYQfhfO3p0pUkKi+FimNwqpaS98fhnz35lWzs8lD6297KEzONO2
	PQ3xHe3uHX0WGE64zUKOqMO6/LlYX5wFM4Vo5jHdirCEzUE5R6LCblnq59Yn6Lvj5r/WFNaEfCQ
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484091cf.70.1797338124794;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwXsfCrRKxMuf
 IRxhTcKjYt7V36GwkXzHDbaKFu7w7eDmgHDGCaGt42nvorHit/QH3czs1c51oBivI31Wp73zqIA
 HJP6L5EEXXKYTn7pyCbbi+MTy5CecP4=
X-Proofpoint-GUID: GxAJLY_TyBpDte7rAQyfEUHaQBcRaaU6
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: GxAJLY_TyBpDte7rAQyfEUHaQBcRaaU6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5g6VonhQWiji
 scz30cFsYNOGSC4AM2/68fLGJdxD4pU9b0cTx8Oi9+GZSqV7sDb21BCXqzKgUQ+JS2YAACoMkqo
 Dj1IDbVNYOh67uPnHCKAEK1hwcbSHvjHzY5XYOBgnCLwqbh6J7+vFYfFu0NO8ktQsxhgWWvUslQ
 o6Ahmcln009CyLcdHflJEi4BMbat2j/R6RaU4kC/w3cfOBqNJtxQqJ6w9RQnNtAxeSe6zaDQ8/o
 M6VOhDB/dixC0lQw4DMaurF5JBOhK/LISLXV6saNOuCgoU8FHO6rJhyg6JsMIRc4H8Ub9MmxTHn
 YsK4WfaI1I6Y16bwmWRTTEWI6AzMgjRCEBt+Mr+8n5vuVdSlMQEVo5Ow2Obb0eUjZjN/GB+ims3
 DyPntZ3ttXPLC3d0nmTCCXG6YaHsacsmASUtOHhLM32AlF1c5R9XssqR6yVEk0iFzVxG1+2ay3g
 StmnFsFWfTqCaQm94FQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
