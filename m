Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770276;
	b=ib+ThNIjuSECTySgLTUj2rrmYm6V7nNRIlL9mzOBGiMof+2RNgJBJIq71XEAn1tXgY8B
	 JDmAB4mkWKCv+n1eQR8cFPxYLRsi1l1kk/xGK0m4y6AG2sb6NujAawKz/HDTV5/usixdJ
	 BzCnyMLm03T8sGGBL3nuQ9F3RJpUuHZ1XBaIDLqaftYBQXkrLzRCm4rtFZSI7Xw/Vcc74
	 UnpB3aBzFo+IyH0oWcpNZszO4HcOAdKeRKj5QHvtWP+mEcgQ0k9nnE7aLUS+ePXjTuW1Y
	 XdCT/lhKjkNL5GbqiT7AT3o5f6hwX4l1cGS+b5qJOWvBvXVdkFbVhzXhDuxteA7qdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
	b=2kf7VIEwaUR+N0jU8DLaAJm/KygVeDMR+BhnlxUK9Aydn29aL7krHe7FNxC3wJgAepiy
	 QvxDvhPGmCgpMTI4zsq75rsfaqTryjnaXdSCOr0S8IUENSbde0Xl5pjVFVix8vrGlDWmD
	 TXNdqW/HNgwsL/5IKKTVvB+ITLu8BPS3fIT5nRe7uYdczqdrkLERHCB088Cikku7UY4xK
	 a0ub25PQxg8B7OQwWgjuMmVOEfsRCj87JPIXpGCEre1UzJPvk8/zA0jG22rWkfECIfPVZ
	 SHNAe30yEYH3sp6ljYEiCLZLccXXHIe51o7IZc/dca65x9v3LdkQMpyDkZixEOpKYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5564606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5564606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKC0Cdh2450027
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=68Q98e6SZcP4oBoaWAAg24Sp
	/ofmKlMToOcGkOpI4o8=; b=PYTh0MzUrU1eXZTdwKDc5oeg9odZIfgplqn4hd6U
	cCnPVUqGQPysWWvni8inUnHfrQSJI5M1bH5LMHDQ2CKo1JSVanY7aJYuSujyFEzP
	q8a7gDNE1YInsG2Q7w42EUv5qm16O/Unvj3IfBkZF1dWX7hgx9EiJu7TdUsyiUbZ
	83FutFfljVf6Z0RbofZCl5HG+lFMnfY5HYYWQ/0f8LiP+jc9Po1gIDdYHMuEC2wP
	/VAryc3Mq8BLz+SKNXmy/R2L5jrp+JueeQY7DTjAhtQLQoQOqSnn5nLE4/pPBsXO
	psGp6nEuFTfnrxE/qSHxUIkq5b5D7W7px6WtZRKZjie//w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79tvpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:37:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso132885eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797770274; x=1798375074; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=Ak+6HZ4oesXpVQ93sYSMdAt+BlLvpAkO7iMTv/lVz74NMCEqbvp5BzLV0pMw/IpLMe
         SLgky5VLHjaIUOFIopw9zK7sUwQrx8SDNQ4m/32PlCLbTKt3Ump3Y43hcZmh1LfNmH9D
         66fBK3f6cJoI0avdXsqmAH/PUXpmXq65uaNaAKkyOWIsZ0/qez2+OWt72eowiBJwHyA/
         o1SiavVj9S4keECpX1AcR05FEawRU8IR7chMkMbJPpcWMqEJLX8EIDDvmf1pgT7VYpey
         U+gO6JOxgcXwSmuw7rnCqFO+THNcYq1en67Xo6Wd9uM13XC9FVQ2n0Z7IAOTaio7h4v4
         ySgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770274; x=1798375074;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=jddvly4YGhoaEZ3AFuwZ9S/PcZ21DV9mgQhY/SD5b48JNSQSGhlfHmeGzqBrvxj0Gz
         1V75mcs5xnPBtBA7f94S7nCdaTvzN4YWTcH342losPzeunj26SgLCOrpkK2xw7TDIUCd
         k61QsBELXqIb7CUl67/HB1GomUz0cSS787P5DOb//pJ+t8/Jz8D8ExmMQybc1jHuXNbA
         0JQ4SN0YMp+ynEXdSGSAgjuLLP640jDnR+jSQfUnXctNy5Sj9TGvkkmtFq1LfvUUTD/C
         nF2xMmJgob3iXVbkGsI27VY5E0CVO0k5s4zzebVM8PVTsDvFPm2RAmqPzFj1cGsw8lvF
         JnwA==
X-Forwarded-Encrypted: i=1; AL+hErF0+lRTRTpfAzc1ISOmTIfiBCTYBgLOP+QOsOHK1w7yhhIZSPH0Z/0J4atlFmKBbWD8QEbgFh//qXUU@vger.kernel.org
X-Gm-Message-State: AB4q+uENNGzmo2FdeQOd+L0+xoLjxBJzVC/pfqZHDEnBy/2YxQmB5WYY
	Qp7d8SYQrRpLBXQDFw/EM1kmg0DXRCJedoRsJy9090ZVZUeTYGq+Czdvw5j33nD8KdKzm73Cu39
	RMFKzgwcAAtwY8Fqn2h7GMfHbjlVQ9ZbJ1zHjJW1tx49NjeQbA2Hc/w4aRiPsDvlk
X-Gm-Gg: AZFdTZfRUK3j+Bib1COf9y/DbJ/Hju7Y2RwLaiD93QqX7sIfVhIoh9qcuIVSlVLdHNf
	E81w/d0agD/ukueVK9GBUKieWJW6wOBKcVWQdeVf5aHNzDhFexXxQD1hwK8wOl2HjIcpEjiOZl/
	YbP/77Wo638FfiTlQO4i5L2cuDb8K8PFbbQ9zuSlPgZ63dr5zhzzdY1/ItAJWPihdA5LLYNWvxx
	0tzkaroRjtSe3kUtsVAQ1hig+f7y0mz0wyivFIdld09nJVOa9uLTVQuNIUiRGpfW5S9DOg/A82J
	9kqcyG13SqEsIu+KzNWO+LP//7c8UapKt6LgxTZPljGWOij4jqdxvaJnb2RN7zKYvol6q42mlpN
	w4JcURxnz4I24A3Q4j0djEWe+7c8El9My06Mag3Ct9VcgV0JiIpsRzUw2dQbs4FZuaL1UWLE+ZQ
	==
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610226eec.14.1797770274132;
        Sun, 20 Dec 2026 04:37:54 -0800 (PST)
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610199eec.14.1797770273594;
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm14772506eec.5.2026.12.20.04.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Date: Sun, 20 Dec 2026 18:07:46 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
Message-ID: <ayfMGgf6fYeFfOms@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
 <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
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
In-Reply-To: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfX3EvLRlHFs0td
 WVVAGMRlnwZVQDxpPVIjEteMdf0Qem1eAF1K8c9UN0syG8drlAJ1uuvwJP2wfdArUnXHbviQ7Eh
 MIBT9W2mF1XT+CuPAdari0aGTvv6NrA=
X-Proofpoint-GUID: 8Ged1skzc6EokvxumX-efSrs-ZANkIRs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfXxOQWNDx0jDMo
 zIlfFu7S3I8EcmdvyXwk9uNeY+rXYURTgI1fsm7ChtyUL/BJ0jLAusCGHFzjd5kipkegzQyt1l6
 l0MLhSc6SlQB/R1fnGrb7XUiUgahFvL21xomg5XpCHgStQ1R4H+sJyCWxsfROx0JdKb8qPfLzQo
 nXxpfJxUlT0dtdGl1G4zbWH4bGPEb2AztjsE/CNhTillw8xSCweIFnKLM+LNidVTAQP62rQs3aT
 smlhCmxCLH9CqWX8+AO8sR/yxcEYRzuZOCvOdydiQ3Q09Oqsuv5ziUwwxFzRzDAQuRrcYx/JFD4
 DCzFhKuX41TINs2jIvccJxDjlSfZu32qMnMxeIc6FO6Jt7C+XUDqZtay8Kp7ews8KrNoPBwWVqQ
 9zrrPRg7fDvkYPn9oA9a6eNmxkigkwuI0/NTRLpw/0RsmzOBLl+2yKd3rXfktyGN4x89l8kM4gX
 C65Jnz+LXqRS0qj88UA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b27cc22 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AJ2sGVijLHz5hjSanlsA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 8Ged1skzc6EokvxumX-efSrs-ZANkIRs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200037

On Sat, Dec 19, 2026 at 12:29:09PM +0100, Konrad Dybcio wrote:
> On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> > Enable the Ethernet node on the Talos EVK board.
> > Configure the RGMII PHY, its reset GPIO, and its interrupt.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v5:
> >  - Move PHY related pinctrl states to the PHY node.
> >  - Roughly sort Ethernet pinctrl states by GPIO#.
> >  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> > ---
> >  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
> >  1 file changed, 45 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > index 2ec3710a227a..c95ed55eab6b 100644
> > --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> > +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>;
> > +	pinctrl-names = "default";
> 
> Hmm.. my views from patch 2 are challenged :) is there no eth PPS
> on this board? Would muxing that pin be wrong in principle?
> 

No, the Talos EVK doesn't have Ethernet PPS. QCS615 Ride listed GPIO91
as the PPS pin. However, Talos EVK lists it as a QCC8334 reset.

talos-evk-som.dtsi already configures gpio91 as a plain GPIO
(wifi-reg-en-pins-state).

	wifi_reg_en_pins_state: wifi-reg-en-pins-state {
		pins = "gpio91";
		function = "gpio";
		drive-strength = <8>;
		output-high;
		bias-pull-up;
	};


I will post v7 after the merge window in which I will move
pinctrl-0 = <&ethernet_default> and the ethernet_pps state definition
into talos.dtsi. qcs615-ride will override pinctrl-0 to add
&ethernet_pps, and talos-evk won't carry any ethernet pinctrl of its
own. Would that be fine?

	Ayaan
