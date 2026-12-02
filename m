Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234801;
	b=vOKixwXQeh/VXC/3a+zH23vMDlp9OuWPO7lj9vGdBTNqOShuRO6o0Qf2cVdwOcjir95r
	 wlwdfeiWUgIiey47ksKaGomPGydbBXdPxfa9giyEFfBoQSlOgXTFt96bWf34dbBIAg96H
	 fc2Gww5C4atVhDPzO2jE7s2Mrr2Mdg5l1vmcA4pe3h6+3nMWYBJ15IsVfsh90VHsnJ9iz
	 pOkZS/8LrI/lq1R0us9c41o+p2+uok9KGExQVYx4kJf6r6j56JB8lO7ng3G7RU+Wnf6Js
	 O7VLUyOmQfRKd1iMV9piRb3RQklpnhCOEBkGBsq3F1pYqfzUTVE7adMwSUJ4Lt35D+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
	b=x1GFag9ovBS6mTCeabuHO2+vZKU+L48mn5bbkX9XUS1SWvawsIdEfk4MBeHqWngEd5ig
	 sxC9Bp0BVj62nAxJd2NehWH42N44XuGnMj9QuQv/iSBPXcVa+r+nmTwSjox3HxuTU7own
	 HVGMURCVr3SC0L2sxpxLDiLWOe5SpS/Rb90yscF1cAJsPCBE2eziuiwRxKS55ESmKVd4C
	 YNzemejV6fJ+G9uZSFBPomXyvMXPQGTepY5X8Nj7rKS4qj0te7cIllanpurs7XhcWOUny
	 cB+5oTNGNVPD2uvVMDsleR3TRlOBpM1UGkG166oFZpWWk/zRUmrAy7SlTLkNuTYOy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTQLbkOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4Jh6+eg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B73606A696
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 18:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B73606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTQLbkOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4Jh6+eg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I61PY1798180
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 18:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=; b=GTQLbkOsRO3dCsGD
	xuXuaOgyy3vk+EOsA3WmKkaY5teWXXXPGdCWwjWtDivLopEDhFk6RkoJHUia3mf8
	u2Tv/ub+s/qcsMG13CAzTsd/FSbnOzCM69e9fG07Pd0TxRIQVj3YwawH6frfe3CA
	7R45yyE9Qnwoh9O5fId1CmhlVILrD1Q4UCYy2GhVQDywDhUf/orHQm1nw8nsGx2h
	zHIC0DKUyVwgfEN/2tXDwNrLCtPi7pwqmUC8A2BfY2xRRdcHb0Mll/WDArT6cFgw
	JEPn+zMbLZwofHSlXMpgw84m4LAygGC3e9V2BMsWv11yCbk9kKulYI9nCmhvQBbE
	jQRXSw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj431py1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:06:39 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso19694242eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796234799; x=1796839599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=c4Jh6+egO5cjdsnX2b4f5t5wXmC7isQjUJkeg7JwLfbQ4PXmaDE9OJm5/pY419fzA9
         4iOeeXztX6Be4cSntXFJQ6nWqmVBSlqS9wZTX4Pn/ZGjVkUp3g6DO17sLrOI1vG9hhy0
         6KBkH94oFwa56vuQvS+FhGYKCv+7A5whtDIBUNOhi6J5zSyTpaUosJVC0Bjcr1K7asM7
         tYwe5Aofi53ij+nP4wNmQKS3aUCxoIIZEZFNjsz1fI7K8/ZL3uty2wbqODBzBYrtgZDL
         6vytfkWDsI+LIboCsRi9Io0yTS5YgZX+uX0qa8m1d5VFqqfgef3fU1z6tnbtswS+pNJU
         kfkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234799; x=1796839599;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=GpJuvtx44ZcRLJMA2EAcQnHB2QaSPGIWiIK58Cg3TG8qvjrJ0xS+SghKNvuxmf6F/u
         8EPx9wDaaizB0X8eI35E30o/k2NT5f1/5JElSNpPfLkaO7hLRgttKNwoNxf1gt3WOCG+
         FTSO4sm9F9gdCehU0LWun5UY+0E3NMqdEICNwcnV0wBewF99xUgOXkJu9bfY84NSeZ55
         hbPvxadEaFF5dd1S1fYYx8gZCphhRcEhpHwkUr6m+Bq0E26KVKxLBFREPHL3LXWdia4P
         HV6sIt64D15DWbenX02kUZJD2/4YfGaIwAK9MwsYZKvuaZo3l89+izIYjVU2t89KYj8m
         CcJg==
X-Forwarded-Encrypted: i=1; AL+hErEQ3+I0SJ3+a52IRt4eowKCphPoY2bscM/bPSkFvuSXINH+0RsjFmf5FZGxG2bT5aK+JHbKztoUNr43@vger.kernel.org
X-Gm-Message-State: APuU4Z8OXD7lyBbY4ntUOdL3IM6GVNitAkGZCELnjXCUIF39x3EZnBPS
	DrWs/kkUcMuS1E4jcT0YNSX5b1tNQqyAXyCoHndi/QCD8WqMwAGb1DnFAQwMMaHp4jrAOBwTyCm
	w0299Die5Qned3wKsiYc8Rsr0rpBw/ODLeL/Xz80gOouieJx3zRJ0ihSK+5VKnDL3
X-Gm-Gg: AZFdTZfpVZ1Nhwxa4lNaPQrXrJ3JeuumtRN2qaOiMWJ4djdQasRN7w/ggh8gUl5iGdH
	eo1dCacmMVqgUkN2m4bjBJY1npPq3NsRDSUdzQrxSxBQFK7TGukbT+Aflj+hqVkF4M30sm3q9lR
	0cLWheea5fQooHze+qWEBpNk1HdCCbnXniXW3ufC5nSRLM7cPDi3wziA4Vm6FRPTdq9xHqutge9
	Qbs9EW5ODJfuH+tlBOzeX3Utf9NmqAYwrv5qnHvWep0MAKkjlTFWBzjjYWspG0Z8thGOecjN4Kw
	klwfRt2bYBIJ5pHpNtUGKi/bNKcnjPncr+5xwuxsNk3df45onu9B0AMtZYeVW4NBg/2JNETJXP5
	BkMg1s7MCD8Cl+9d44yOMQlcexgOifm6FDMbDqjlFV2Nqn9KnTLO9hvPmpbwbJw4kPVM1oaod95
	xObfBop8FnlC6gfSLJNl9V/NBAkTI=
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584468c88.12.1796234798935;
        Wed, 02 Dec 2026 10:06:38 -0800 (PST)
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584428c88.12.1796234798292;
        Wed, 02 Dec 2026 10:06:38 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm91622516c88.2.2026.12.02.10.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:06:37 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
Message-Id: <179623479688.2196355.5785059664816529517.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:06:36 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX4qO7IEfyCa2E
 T55EMhCmD28A9qauF66D7Vf+dmhxk5q0LJnVIj0fZQCEvueVQQdoWtj3R2V15kY3dkJVVavAtIL
 bUNmZVcmkJsF7R9Z7wLLxbn5qESrnn+x6N8uBUdTspIcSdencnhY8v3Acimn3eDKVMb1gc8xW2H
 DYukx4IL3ZtPFC1BwTR+XlaYNJm4OD4C1DYC+eRJXLlPMSv6tj358WqiGhPKNqa+kg7ayAiZXyw
 C7UbcnVKPQ0M1SWQZvcz+z+PwJtcvekKW04j0iqww+kJw8DFXys7OSsP/EpWFXqrlQK/ac3VE6w
 6T5D8QFQIiiGerYsB1HE9BXKHTdZDCnjOMPzCT/h+xw5jQ0AnTzMhoz9kLTUwXTmIsivecwNj87
 mGaGVxEItS/FgH/e5KtwxxITJe9nK0iZI8MROQug2pD+Lc424EjvH96xt/qnsNcEJ1tlZY6iNVE
 VPpi4YEXI4FW5rDvyaA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b105e2f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=24usEwk8WXD-agOTBgoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfXzrG/hc0oNIet
 UZRrtu50ovk7N+PDPBmcrRWJ76cUTB0t7VuZXZOQ4eZDVkWt9AOeD+xDx/UZnpu2u4N6i9BL+VY
 TLldBf8j66siIcon1PiVPvIADkoSRCA=
X-Proofpoint-GUID: DXEjdbIMm49B2C21Sd6ww-iLLjeVZeYO
X-Proofpoint-ORIG-GUID: DXEjdbIMm49B2C21Sd6ww-iLLjeVZeYO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020072


On Tue, 24 Nov 2026 22:13:26 +0530, Madhavan Ganesan wrote:
> QCN9575 is a Wi-Fi 8 (802.11bn) PCIe target that represents a new
> hardware family distinct from the existing Wi-Fi 7 devices (QCN9274,
> IPQ5424). It supports 2.4 GHz, 5 GHz, and 6 GHz bands across upto two
> radios.
> 
> This series adds the initial bring-up scaffolding needed to register
> QCN9575 with the ath12k driver. No protocol-level 802.11bn features are
> enabled yet; the goal is to establish a functional base with the new
> ATH12K_DEVICE_FAMILY_WIFI8 family tag and a dedicated wifi8/ subdirectory
> that follow-up series can build on.
> 
> [...]

Applied, thanks!

[01/14] wifi: ath12k: refactor PCI window selection to per-device layout
        commit: c74b39fc5c190c322d95f2251ed841572df053a6
[02/14] wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
        commit: 1902adeed945062badcc1bd39a56aa4480c6013c
[03/14] wifi: ath12k: add QMI support for extended firmware binary download
        commit: 1732fa1b573c8b05aedc9ec56623ce704db75858
[04/14] wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
        commit: 7a2db53894bea29d5c8a2c8a32c2991f09b00580
[05/14] wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
        commit: 20a83ebc841a82d1645994d1f1b677f7f05286c3
[06/14] wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
        commit: e157d5bf8c7dd070a617e4f33e01350e449df223
[07/14] wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
        commit: 860bb9669097f57372602d0b8f307c9a9053deae
[08/14] wifi: ath12k: add unified firmware image support for QCN9575
        commit: f50d15facd13abc16a52d1e865c43775300d5eef
[09/14] wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
        commit: 45f6f5cfb29e47ea12518f8fd891c0e8e77f2325
[10/14] wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
        commit: 87c7880df6aa816ed4b9790b715e631a349cdd68
[11/14] wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
        commit: 4c4748620a79a45bfa5462db5d822f70314d8864
[12/14] wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
        commit: 16576c97120cf5dc47885bf9eaab8c7b0bbf3077
[13/14] wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
        commit: 7942026ff3d15137ee55363dccb3661fe87d2375
[14/14] wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
        commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

