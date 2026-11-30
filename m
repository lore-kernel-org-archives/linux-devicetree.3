Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032182;
	b=tfiQMtv9TvYC6rRCKs30Wlky6GMlw/UnKaUIs0oUueQkH+Hjr3enB/sVQITfgj0bKCj3
	 3z7D07rE+73eJ1M0T3hjuRtafpRIhrtuyGPC8HBRs95Zuw5zLBhF48zMVAGi2f0Hy9uC8
	 p5ohzBOYJIz6gfS5OJeQdqTSW6xuLRN6XSZzWE2NXHvQ2cGFF6Sux3PGOUJTrW+mkMUq1
	 Z9/feghuMYsDSAt62y2+ULkPQRtWClenc5N086oTafc39RaNoaeM7opGtW4hPg0u0hC9f
	 eYtOPeOw7qrv1w8Jf6o08kP/1xsqwMiOO1aXypHjeGL7vCS9mELMn/FMFIk51X6Q21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
	b=4w29pp9lpVmreJr2U129+a7HnomF1nRvD42Te9FmyeFBoCd+Vhq57rpdPymQ3JvWwhoS
	 KdqexTmbdDdL4ujEaPEBrIRbsTQujlpKR+1ry0lc73WQvIiZ4oarJTqYd32Y5sdMOARfo
	 GEPDCRrTjH7UzTNbGF9GUn6KFBMxM2h1vryL8/2V5+bx991BSlSP/1ipuwVzFOfCS8HYc
	 YC+LncUmYJytZoW3SRJRl+6vQJcTr/EgisF2mw+WlH1XpnTT3Rqf7XQqGJiTgto6djJil
	 rtwBiw6rFrrpWtb1e1nmxz/RJ4vMU034lI9a+HdbHDHHzt9vV+24aamDrE7iNJYZRTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BVg/rSQK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED28606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED28606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVg/rSQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsqN1721300
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=BVg/rSQKqeYiukEA
	CZrUZ5K24/88okoOedykaJzLRRQEd0x/aXUQuef+lEdyHIDlj0T819F8GV8EnhfN
	63aV1zIcmr5mcz8YoBqx+DTBiElnjd1r6e3h7o0SCykp2hGoir5A4+I5ERLbHp4s
	DVZpjjAuo+SydXuIAl2usCDcb6nPOBEAfFJ3TaEdlkDlqkvGNz+sYMz+W4ARR3ha
	a6mLbTJrIIY2wG5iFi/GRuS+sKfyqmmjLt1Kz/IqNQpeFjAYYWlvcszAPaVPAmcy
	ydZzpIpukHyo7f/iEWfjw7ax7c54KGaBt1sBRY07cIvTTzUrjEhwPB9vG3tDHaVA
	e+6TlA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrj2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso15967741cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032180; x=1796636980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=Bo7g0uOateNLRkBdDdUwRwUs4BRYBnvIhCvmybWsBHyknXDs5RfHwXkBR28MSfOrVD
         y5T9NN3SfEVI/NGUUFkFuGIZt1jnwnwE0HMN+T6iTJj73+UIbqLPXbiPBvKRLAPcKDH/
         AmAER5xnQXadGdjp9pVmF8ZcxiIh8j2BvsXonF9YCARTZAv1FT9yJvqO/3Ym7aOUwpNh
         SgBqr55rzBdx43PHSVt5BA1uhQttbdJWTCrd7QhkOtsirb+gBl/u7Gdf7g7oDjN1KEnG
         yIPaqjvDN5LsmcTm8JTtmOEeqpKrW5t/cLATRhPgVGBp19MwNpFtp5PbbxB8cdI7Ljni
         GBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032180; x=1796636980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=nxV5dIzxzFoybGWNaRFRt47liqy4o5gjDzPgBYYYM7o7v3dIWVaUI9BTSoey/ObgbQ
         mfdlbkD8TVJj+IzBmmvlG7CKI9xhDQvUwkw9K2yq35tELiu3sVrAwO7dge4CXv3rW2zw
         JGuHixO3w5AqoAcsSdZUi8bbc2orUZkALs2KkfDal/lA/3594pwflcyP+oDY6VFP4onN
         hmAnN65SZ+fsjMML+rFKivfAKT0MGA6ZexJCdM21/9LmJPHKp3u+sDqR+oH4p5/mzJqJ
         Z4+1K6/huuZxgWOcJVods4sBjP5bl9aiEaihDJorsHhxT4qFz+aqJLMDpSNROInZ38Fa
         uGkQ==
X-Forwarded-Encrypted: i=1; AL+hErE4v6+5y+hTVIQtFJfXexLvnO+cXolYQWAhxtcBBhW8YQbx20pq6Q8lvrbocngFFoy0FUeKMx59TxTr@vger.kernel.org
X-Gm-Message-State: APuU4Z97ekKcMNB2E9h0p5+a15L8cIoBVPGrTZMoYc+C0ZXMuLO4F1I6
	9Cl4yXdflRMStlQ7qYFHMxSNHiJigVMI4KTi2I4zdAgeBGkUMZNKmE0QTPEEiMBNWHkKKASC3cR
	0KRsTvVBrkmnzcLS4iGS4FjdCeM156Uhn6DPRX0TyVtXb46ynCmLNYBcTEyF98GFQ
X-Gm-Gg: AZFdTZfJSDAF6yIv0ahcGZJ9L6lwF3pQZzG09lIYAuX+ObQNPlkQv79D2KPut2RxIQ/
	+Pih4OYpGFyUjf+UmK+o71cWxilfkhpXoZoNttKzhxrBbr4sft8/74qi1iCLKiKDMMaweHvSe8g
	F7LJ0pirOz1auP4bV73/rNPogepPex0FcGFLZKOPgaoVZiSIU0+qtpZw8LPz16dzDegsC/7pyJw
	YmJ6IGZNekWo2TH6xXZSfrLGZyszHIdIZU/qjFyRh0KDn+tI/VSsInb6OAZbCpV0noyFoO/YfOq
	EypWOBdTGjjIeNTMHv7GoDY/SEUbssyChrOEHVgQiKewMWSzNsXXz9KF5nwRPDtp2UvWEdxphLp
	csYqg1Cd7kWyoupzH4OnwwCwV8UqCmFf/ahjks1L8b3Q3AD7r1SP7s6WngNpmE2NF5Uo2Nps=
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276451cf.2.1796032180466;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276221cf.2.1796032180013;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:39 -0800 (PST)
Message-ID: <5964cde7-54ec-4782-961e-86388b6edefe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:37 +0100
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
Subject: Re: [PATCH RESEND v4 08/20] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7so2ABzMNZvY
 sC8Tm93XxNNoBR9MW6auq22x6vAUWOjmJQXXzVCa8T7mN+eJkb+CW7PziyiEW4ldMmeJHRLlV0A
 IVEeKPWGbutPxWKzdaHFHAj65cTAz6w=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d46b5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hjoFGZ7mZGlOR1woDgQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 19zIoSILMBoBYXP-8uJ7IYTGWXeeeRmH
X-Proofpoint-GUID: 19zIoSILMBoBYXP-8uJ7IYTGWXeeeRmH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6AxL4ybmLuAH
 cOCDCjdhdIisQ5rcTW6eACXeTJNnU9Hmq2IiMe9wXzRaQWuRDIA2L1dUuGXVKtpn8tPmd185zcR
 7FmrivE6zmlYMmg/ONOrUGB51QpUB6pz+k5VCf6Knzcyeq7vY276Yj8ihDy1EIKkhnDZ/n9Fsor
 D5dgevMbfqttMZqUO65n/+bRyXw9OUnLNV5yzwn+S64xqtpxM700n3bffbx2eZSozAulE8dJUwi
 b7nHjkPXheyzBnHNfDzqJGocF3P+mfNr2bK26Ez80JQPNCua1gr8dhzZdi+bVkzt4a5jdp7HjgP
 WpiRDmw8/8kBTXpSOs+i6GuYBgNvFCuSP+nG857SpxFEABYJ0OSo9kNEorlzXww30RSEm/1UBT0
 TdX0KLzFBGzOqjbNOlg5VSMmwQjP7AFV6XAp7Wxee6mM+OurcYEkorFozlpjVOArKFbUPRdyv3S
 NEkHze17o/QIv4QQgeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
