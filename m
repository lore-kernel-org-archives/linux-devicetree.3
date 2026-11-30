Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045474;
	b=ev1lM/dEQivTbW8ELmG8TnphGC46TBNERGWbgvXLSVpEYzn5LanYhuC2+Qnpa4qyXLHM
	 mjnmZD6w7NiAqpvyak8SCpNPtg9P1oVI+v9FF8xvl8v01yRmDhbIuAcTctlAltiP0JL/h
	 axPZSpyQq+CoeemdfjGgORzJuQ0FqmRsNkHVAEVmKKnCOSXpr30EWZgXzkgkd/64qCcll
	 Af2vxdKeVUDJ8sEVATy1Psulbd0LzKrJZEjjlXfDIAgkm2yEDNGZ4IJ7vK1XnUDP7Sy4k
	 lDTUJuNnrdGvRZLGYZSebRJE2XHCe5msyTbxLtnPO27/zIkTgtnmXOd4u5rFZ2cjOHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
	b=tQCPLk9ILztwU0iHwFY9ly7dsnu9azONYO7WTc8YR5sGg5WsIzAxBzCiOgnHloeFRSLm
	 nuPKUrHDk0iAGC3+4mk2EfQkLcf5nPbHxIePQ6BysmO5OEXerpINHN5eLayTSke+dylyY
	 RR2uynsm+WAJJSz8GqBjbtN6KHJhHyPPooQqOINIyd2k4/a0Fa0wLAWNn/rM3aYZxIAT3
	 rp8eXbcJqaH3F/ujwqpl7/NkyKX+VUg7SBSM6V8LvEsEyPHQ1swxKqq4XZMqV1jNra53V
	 u1YWgBHaPUZYcq+zkL1ISkFbwyoqmwSP/sxeJOmx1FClYG6QQ2XB4eb1Z/d7ke8AAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B344606A333
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B344606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD85mA3097057
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=; b=cGxXiBqgUY5P+iei
	0yMU8OhidPZiHWZpTJ1kbwHcLwPtupiy+/retAHP6sSIsNDsei5ltTioBuWAexuR
	WUNf+Gdsz/YHM17F7qKLf7syxzQFpayu9iVXmASV2XmtKHiNNBPW45BUkQZoVZxZ
	XFh06SIuOAuHOAbL7SKW5wJu48MKbOemZ2jW+4DngozIeKiEpk3H6V5vVEVeo0u9
	OhZbajFyorbh9KVF6xbjZYzjxDoAL0GVRtxlCNAdEMWPHcDu4dZ37YxkMuK7ZGAd
	vzmrkSTwRwjEBLC5FxzZJVhl1m6ZtR2Ajn2M3ZPkAq8k+QFlXzrFMR9/1YznT91E
	iGAeLw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8a3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:13 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so6299641c88.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045473; x=1796650273; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=TfA5rp0I4OJzLj5IAw3/4kkyosCbdeeUtdExvt0H9VK8l6v2W0CK7EqrP/Bhit5iKy
         HinYIKyDUghpG2rH8tFNfYe3m8eR/yF8Wv7YoO60chCJtsoKvvHLJgCGVwdCIKdy2jPD
         NVq3ak4/VfhmGlKDj3PGsUHjfhCnfnQ7CoKlm9tVOY9qiBldyd0WmhUrFVr67FFSSiFp
         eIb4GO/aIzO7MKrYNTSzydaT3zJIIWmCePEqbiILmsVhLkiCmJwy/1WNdI+7PVQpIf+E
         m6SHtV3L69rBrEXiXfXglQ+cCJrzG8yV7UFN1wHpNNykWigRNQNyqDLxedWoeiv2MUxN
         q92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045473; x=1796650273;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=OwEhV9Yi0v/Ep1NXE6gVLvcHBQ43FGmVkwFpOKF2U5bOoiJTGFjYgXwyD/Kfb54B2N
         Vjhl8ZvoMtncGw5m+an3H4C8cnLAd9yMhL81a9wJqiODT23EfeUISlCYQ2PshnjoQ7wg
         NdZ2BIA3mAc1RzpmIMkV1SeNVFzD3GZxFcwi7ki86RbxZLdQZEK0qrQXoF7XRY9fw0lf
         AnJbSClFO745C+qg4aUsj6FVGSDC91Alb4PoyAadR1Savo/CS6fpJ9/6WHDnzz10Ts07
         kL0ta0SGQ3r8ENH2B4gSiaaTXwOyWqchXuHNYJ03/GuIS6zHs57GCscRqC171N3MM72f
         Zflg==
X-Forwarded-Encrypted: i=1; AL+hErEPk5w8zn1KDHKbKVR+f7tuYFYdgYOirdYg6uC4XCI3vbKndA4Ujd2+DbHTrSQ8yHd4Z+QfaT3CCSsK@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZF2rIoaIQKjRFoFjq99j3I92qKtV0uiQwtROoPbU4Ai3f8Chp
	YqGuv4nN1xzWmCZKIoqr3XuMVY6ADLMdwIVBuy2QLTQeDCSD//dqZZDk/bCxxfh1tL3Dkztegcn
	aK3pFX3UvQiPYFMq/u5gzny0Evwds9Yv68x14p0ErDl56mJNbvNtIklXns5D10yAt
X-Gm-Gg: AZFdTZeENkiHHZIXkrt0g1sNno7BkpnhtQexZR1grWp3uN/ZY3E0up6v66utnUmHviB
	Zzr4+WdIDhbOfoZRmvJhS8dkYv8cCA6r1Cnn//wjo64dTSCTX1zD8Lr6mQZEoeBfDelYILcTbfC
	0ZRpr+U1g+NZYSXB3bdqLPGcvj8SQOstELwh00TtYH6tsqkDOxJxmVRNSzqa6BaGVpje3PKttwY
	t7mhUD+fumGe0sqfEzzkT5/xBlVvU/BSnEs++66qnKSbVvrEPKBkVNzQ7QDp55Teb3lszaZ2PfF
	RVhPeKNshWmJAx1u/915Lyly061x5MVpE7b2XBBDGWrOMS78pagytL0pGFmtr2pKSaKPDgmw3UG
	+jQ98DPqJeT6PWV+0BIZQhAGRBp5pMLwm68uYkZens4VdPQk3xUv+1q+J2h+rsnu0SGUxcTk2A3
	c+RqYaMeOZWD3SWJs/
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213276c88.40.1796045472582;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213249c88.40.1796045472085;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24603797eec.12.2026.11.30.05.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:31:11 -0800 (PST)
Date: Mon, 30 Nov 2026 21:31:06 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <aw16mqEn9dY5iDkn@QCOM-aGQu4IUr3Y>
References: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXwQgvdJvekITJ
 j5Jbjed9JzLJnRfPOHBRNXp+8O3gE4nBygR0S8WT7IwDCamBL1fF4jB5IJaoYGaZPBqxxLnHSdx
 /xZZ171BTiulhBBYxdtKGE6KAhiGoQM=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d7aa1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=beWs7uoau_HqPHECEroA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzG3GC9ZjmqDp
 HFeFYRwhdEJ5r4Nfb4vgXzhWI1lIno7ZgWYhi7c7UEpjTp8nVGZOgMNEK26ZGQD8Uu1XRhoMUK9
 /YvuvC/uHl964EgvpB4CPSeLRAuW2C3tLP8ut2h7a9Km2p9RSxAkNFOMqTZJ6BSdqJB1dSxKwAm
 JYYZL/cbdxoPoN/zUqJ7/7Z4hVSv33YoWRWghgs7HOljHP64EQuY0JMKniDjpg4VQdahy5OEprd
 AbeNEVy32qgWAkrwdhFalp9Lbskh14yQ0u/Y8uouyW5PKMbnW93Ueqcx9xuOxx24ANS7AoWRpa9
 P6Sa2yjJw1vbWXnDK6lFKIYfDDgrrDenc4X0hu8ViCmBbQxhF1JAIootL4vi6/KecnAqWWTNWTd
 pgXOikpZ7QiKGWvKC+O5I0nPmjmOYegvnf3N5MswNI7nS+FeSt8f464tAZV47RFjebZZ+6ljf+k
 OsgMXfqI9ga+B8Xf76Q==
X-Proofpoint-GUID: M8vCqFIiQasTuFBvunLItZALQiVWh15J
X-Proofpoint-ORIG-GUID: M8vCqFIiQasTuFBvunLItZALQiVWh15J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Wed, Nov 11, 2026 at 12:19:38PM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes for v3:
> - Rebase on next-20261110
> - Drop RFC tag as dependencies are cleared
> - Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Ignore this version please. The dependent changes got dropped from
linux-next. I will have to send v4 as RFC again.

Shawn

> 
> Changes for v2:
> - Tag the series with RFC due to dependencies
> - Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
> - Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
> - Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/
> 
> Jie Gan (2):
>   dt-bindings: arm: qcom,coresight-ctcu: add Nord
>   arm64: dts: qcom: nord: add CoreSight debug nodes
> 
>  .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
>  arch/arm64/boot/dts/qcom/nord.dtsi            | 3088 +++++++++++++++++
>  2 files changed, 3089 insertions(+)
> 
> -- 
> 2.43.0
> 
