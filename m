Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=5UJEddnvm6bLBnQBTvCW2sioG0QR46lJWrwdYYje29e5pdBo4qziqn3ABXfic3gjrFn7
	 rruEkOx5Z7cyeX+z/bHxH1sut4eEIC70b2Uue8QFDC7KENCySQk3nbN6WZF3hlpKPDlry
	 i9rN6P8ou5svhGa1SP1aMMmF0JOepXmBmewQ88XzZRdQOK2bMz8jGOz/WDmpILw9a5HWD
	 gs7yUF9MSog4mMXqD+mr+pqxamuKkwrchfF1jvAfR6xbMzUxUyAtzzz+FVtCWK4DaSsyB
	 lsfeLWj3niReP6PIDJEV1/4SceckDqJI1Hj74Sa3Sd6XNlEj1GRAfNf2ZR2prHEwxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=4AKtli5FWxi96NhW4uVlAYoiNsnc7x6mBRbwj1pdCvjtGZ3hScRIIP6N53cA4L7fSIRq
	 f1ZeqHd/hY0Ur40Q1JvoaGbKoM1E83ZKC3zMDGNLF7kE8bYaiMom/EtxuqN9twbxs9gx3
	 2/B/yEmYb0QvAFmUL6GeiyzmQuho18PJXRfO36/HegGg5WSx4o7l3R5b1B5E3vC2adt3s
	 vHfGsRhPSzzeSbpc38mYYYH7syNZ5TP9zxW1Lfyv6iqKawfZ091hV2i2oXlEv1cUJRxza
	 XZKTVO0ySsgXKo6dByFvkCPqgqzvzPdJ+Rpm1fiXvntrqxWKLp8Ysv/w2nPdcSRTruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE562606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE562606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Gvwn726525
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtsf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92135a58c91so17492686d6.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=aXWt0IjF+1CTOcsLnqAxcfW1smrcwC3/cP5y/CKHiBg99r4I4jFYMkAo6fxVVemooO
         sni1sCs8bor7M8g21kC2j8dTnbApxwplsWttEYZpSWVSw0ZyQonW1GuYipOyCrpT2p4G
         xlpeAlg4/xXcX9d6Ud7q7xA5UpdbNGtqf36WJOCrUSDW6+6a0aCu9aP0trzVW4G/aLwY
         JVtQh/CZxQj8s5jliBO/eDhFoOYTie3uFVUCPCZ3nfjqJkimY6Cxg2vDZ639SAdhnZZz
         XIQuNoY1kKUSv9YmRW01YJvVblg1CJtr7V1zSPMhiD7xgcq7EnaVAbJqxPeNpjBbwX55
         dStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=2njBKwZvHgy1dJVgddUWVkw93zznIQkdutD7G8SDDVrYQs+CuSJStBO8yx0Q4FYWN1
         G05t+skUIfOCWFee+mRSDWT9ipEEeqR8RgAB1QZ/8RXDpH+/2OvgOp33mhMH3F0XNbPN
         g2xF8TzUx6W1pEvn+SkQbDDvDDNquYmiPAcDiTysJWymKMofiKbvZAr5nt05xnc3QAqs
         7gk101BT9g4WuuxO5WMNF6fTKq04wsS0oJTGMbKjilmUq9NwqeVvdKD9m6fSIXzs6Z+Z
         xppLGzp+4Vw2EPDZv6wC5PNjZsly1X9drFzmCJaL/MKPdCy9TpafVL031h7GIwDHhPtu
         scEQ==
X-Forwarded-Encrypted: i=1; AL+hErHHVVAaT6/9jKCb3x9lw2ciY3Q1H9F+V3ym1XusGDGiGP/IYPiOsIZp4NyECGVKRZSwnb+JnndYvbG9@vger.kernel.org
X-Gm-Message-State: AB4q+uHS3FK4afF+wFyafTTi7VmMwEMAfo0q7Mp5BkJcZteZoiIN0hoq
	mt5MdUvmdIIgfiu84jDzNX2Go6xfcnk67onmpzPkBDKSraSc/gywh8Y2PYBtglTymWjc/+8Dba7
	A/smjGKqXcnXD5jkFGN7DazD26rPq5w4BrAsHw0GuQwJ+zIBMrw7CmfkPInSuz1S2
X-Gm-Gg: AZFdTZesmoI5W/q6zBFg3BtKcXXEsONn919+IJZzLmxMseRXTAdIdYiPXX5J0MJrJys
	1ikBNEzlxLF9gRYRtyPnbkeChl50dnt8HCd6e8vJf8Cs6dNL5V3Alx+revO/mzAkP1SyMHVXo4y
	BVc2VqzEQoK+N8eBc9g0prkzhDEnCxOmaGaidtPeDb3xdiY7sb23JZPJU8MZYxMJAhmBM9BNPM2
	9PLMw7zBIN5CnD/e/NSEtNfAgJqGWxN4j51HJpD8JfSyGEhjzm2mlGU8GZEKOIvQLjAGvJgZko/
	5TeX1d1D267GkcNRH924aYJFk2iXAH736UBYzWulPplhzw/aSdlt+DeD8259cTZr2ZFshx4RSAt
	1yHFGhb34nO15qkeLzk+RPWyEDeSQpFmvSoYEa9SdCKgSLvfOXs8jyzNKmodEXjOc2spP1xxSAQ
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627191cf.54.1797338086008;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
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
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6/Fj1G1tFI2e
 jDptr8w3TaLnG4TYLS7+XGHvPfXIrcKmJM0GznLBt4vUYMUHSINyfeivoD2T8Y8tStaAJqTFPP9
 IozNsp6HIDb6ZI52yUudDIO+rC/nhnHOuQBcDAz4JFoONBCP+OzZDJdCz0oMWEPEErz1iXcFvf4
 vA/hFwzJ7BieXocUYHHYjIIX6cUnXZlQ9QQQxZdRfibtKsksl5sXTMHv1S5cZWFLzwY7Sa7Nhp0
 qKOERpGQ90zn5csJobQmmkEMU99JdU+Ybq7Y1ChzTOcMEkdFp5RRUKLZylJw8XkA3wkwwdoSHPN
 OhU/ZYW/CUtht7cxLeuTHc7sFTfe7YxLiHup0vjCR0751QNFxKGu0BMDEiWt2v4f+/8++8hiO3u
 cp6hLFCkKFbQWmFu3lKuDpXMaaGybGE5gkLkdfFk+gS4UOw3oc6JxdRFsovq08kaG/KfJ4RDhZe
 I/gMrQ191OakyPLZiqA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: YVU7Eec8H79la6BBV2SP6fJPJb_wMUOK
X-Proofpoint-GUID: YVU7Eec8H79la6BBV2SP6fJPJb_wMUOK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX+kFyQD2PWEua
 OzIxW1ZBYyScM5XqWF1ZmZ96DDmS+0+h2AGb0REMCQFHOxDoMSA4MSwXTTow6yXcmUC30BvL2W5
 eVF7oo+P2Q6BExhF9DrPOdMAX1UD0eQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
