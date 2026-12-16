Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415906;
	b=wBVq6/5gV7RLbFtVEEhTOlLzUbuwYl367JJBTzpQ4/2BGK0ebR0OKwCRPudR985HBnap
	 iDgyk+jJuOGtz6E20D7VEpKDTe3qYT3nnieXxEW1xWAL8TXk3tz+fLUygchu0za3dNDMI
	 4s6xfjN6exLs67aih/EHYkahCo5v/2lf3m6S2TYJ1nguewdTsL5HLfYu/S75H+llbmCIk
	 jymyBp0QFySJNU3d1oDF8fe68EMSCuHElodKlIeOYRmLJBa2NZ0vQItaIyxFOLwWQ/1Gp
	 IZIU9YMw6EAT+ZiRvnTMPGKjo5HeLv6HyBuHonkbEF0uvjl2A8q23yNzypVkf+W7tDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
	b=UaYOp9K0tVA9JOduqNfDAD9mS9oB374lxMRar4oxjEbUrXSmvI8eAzczye/RNuEdQdY2
	 nkAARL+HHaNfwEiVH6tUMd9WKKfYBplxYrCi+bzYkYCKMpMB6e0skQy5lKUEBu/VIVd9v
	 5t33MknBhEIZCAzOaCT5YFhWO5eU89WGgzJcd6TwiRWRHdkQwG3ZUIlRV7gnAT1AN6ayL
	 yt1ivUKxj5Hr3nkM5c4n/bZpkueJoQnQE84i8Fbf0MtsL2R9V0TzDCprtaNYEA6VuKyvH
	 sH/XMIzFbX9YQsFW/DQt50fEBAsu5E4I/IsCpYn/AwaE6q1FJlXC1AEU1SEyXgKRjhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C9F606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C9F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AwKO3435757
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:11:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yxTofipjck0BgkvEq4MWRl3A
	NKYaa4/3w5TZlmlhErk=; b=I00X38bwIM5z3COphDq+9Z4eIqE/wZOxjyapYSOd
	mcWwAn3MRBvwpUkJR1Z97z2VerqjFA27ep2zo3+U/P07SoSp255bwfAjmCYMC8/D
	+cfMCb/GXz24mjF76jx5PT8zO2uvz0opjQ0QTtwSnnEWGpXkAYf890oz5aL/+7zZ
	lYCrDeT+BP/lQyDEMJr9ZwQUbr0/oW5fHwLOViG71DYuK49ernPfq1x23nccw7Gv
	tA+MK3N3aCPLrGeyBfZ+V4aA0nGBt+22ggjl8qs7JEVfEbSQg6Ty7hjHhcwLE7M7
	VhTO46CcAcOl3uLvqm7fd91iTzlqw/0YcXVzaKJB3oQbDQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh22x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:11:45 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so4721819c88.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415905; x=1798020705; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=Kk8R6XknRLznOJ0sHO4GtCTY9NqYW+Sk2RomMJxHMB+pn0hYK1B4hmQBG0mk8zJS6p
         YFYBJeLYCvcBRdH654iBbDoBmLaH2os2+skBPI8qYPQuQ+ZDC3CwP8qU4/xkwlXDPNJD
         eidGfwb+6thgK7oqG97rIVrniunSkdehvDO/WUitT7Ewc+RXUpcDvZuyLqZh8j6TtYt5
         HNsozpjTcHQ3Z/bul+2jtkt8W4cGp7/oSnG2MWtqOwL+og0p7b4dkJJbvSAScvQTV+HT
         3jhx3vk8H6B3yZ4ReBRmE0Da1wenA7Ae6wpR/xBUjCannFg3kDqC5RhP9VKTj9EVf/Hd
         dKEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415905; x=1798020705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=Fnes+yjd7PgZXcdg6yC7Ks0UbH0j3r/1lZHgWkIgiuMQMeHJyz9pij2JYKE3n0HUoN
         A5liVNUXuEcyI7mkZmL4rDEP2Rh4DJLftl2DYsZXXv5V+7dP5GamuAdjjwrFM643CHeI
         VECXnLUWYoo+sOlYdK5FKxbOkhdNdarHzE/d7d7fqy+ppnV3Tw3SX21fvb7V5f+HQQHy
         40dV2XxzzKZvYXeAKbFNkhH3FPYkrVtrqowGnz54ZwCDVzbMERAkDQkltASPs+41sbhG
         ScxrRKGPYHhdjv2yTD0xi7CrYWX9zS3w6AhatNqF8orVwPppT1FCmthqDdRrgADcIPsF
         am/A==
X-Forwarded-Encrypted: i=1; AL+hErFa0HTWb7ouc4H9lQacpsSrOrPwkJPn5QNQ1KfVavas+ubv718NyzDXcEKu/PKJuCpKo3mjRTdy+bu7@vger.kernel.org
X-Gm-Message-State: AB4q+uFBTEnYst6Bj25gYaY98FcgMOk9zSWfljDv1d/Qmpb7VN2pE8QR
	03JnbKg6Ruz+YbDNQp6rpz4+ioAfLIlzsCuTteIKWmxm8pq+ok2UisdM1+XK6lmY1IqW8n2RGzD
	BeF4Nzwx9+e9xqRWMQk82AVM0DFfq+zbB/BPXi263corxBVfTE9gGejW0j2N4lypbme8AuDOs
X-Gm-Gg: AZFdTZcpvKN3UJ0gIcuOyUW10nftTEf0pZrOUrRnZz4MGZqPNM5TBFHNErkKDCsscm1
	fBFFsNPdZQzE1bY2PGBBb5ALtsTaQKDlIZiwnNDNJWW2j6qnk91WVOf4P+kMpOX/85P6EaNZ7+v
	yT1vbx8pI7WezmM29fvQwqdZ2l2y56DhJUABo0PZ6+F1/bD0DhxaOM3Wl4xBjWOHetXgQ2tM45P
	shMDwIZoLbq6/ileHAyzHNw8m5q/DnoA5ckgHpQ9+sWuG0gGUjjJ/Oq3al/WoxxkLMAGX6sdqnc
	RwDSbyYQ+H/cTXRHTpK4sHTe6WySDUmaTW2I89RTT8rAX26jF364pjWMYNX71OgrKXaeGc3nRBq
	XSaqWAsGf2yQavzCGQB0cqChlrmmC880lAlPIbNUOgjfNGHD389MEZPaIhg6uXfI9Cxo2ImHIZ+
	NgPGVSQpSHAQExhTs2gILdvEG+fg==
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363496c88.29.1797415905094;
        Wed, 16 Dec 2026 02:11:45 -0800 (PST)
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363472c88.29.1797415904555;
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm10158191c88.7.2026.12.16.02.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:11:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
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
In-Reply-To: <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
X-Proofpoint-GUID: Ii1_zupq5vEeAz_J_okW2yeB3xzyY3CU
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2263e1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=-yMIN_lSK6ypswCGlfsA:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: Ii1_zupq5vEeAz_J_okW2yeB3xzyY3CU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX960EUQbexrYJ
 OS38AgdFrQpFznok36cBXfe6A2RBR1fqPbiVNQwP8L8pj7mn9h08gHntNK6A4M3wlm1dnkAvS0/
 gZaSL0qoP1v0Px8UyfeJ/Nz5BZ1jhNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX18Dbv9PFyq/h
 j35EMaZNnYP6Lxm5sKb56qH6O6MSjQlFrRBpP0MnNjizA3O1q/z1L9aIgSbziz5NUPjKYxyDPny
 zvrrf5KKmAgNT6U3vNAaYP9bDERKhWA6gzi1wzoX9aURxld3VyJs8Z4Kl0zPEL9TfKdAITxm2vU
 Rin7ReX62xT5ChknnRVmWtXwt1iURYJtfdugvegk+Cj+2U28XYRUstMjv4HgnY6QmLbHqOHt+EQ
 DNMuNDrh6q/Pk+OSQya5NW5Nz4fClH/qeg6wsaostWICVnMuHnHndPl9eoo1qZ3xHIGg8YxJ4Z/
 aiUzJzXbIR2tgLVBUL+tS/uTO9k2p8S+880KU1Bit+XPLrTqrumhJ0f3mn/Q+3bZL+cdbFHCij0
 pk+UNx8JAniWk/NCoXOLuKISeFAgV7apDEHCKTS3XUmsh6nGGhsSCLADOMl3bvpRkZWKDQdzw80
 ZhbppdETgQZt7TRkXEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> On 11/12/2026 08:43, Shawn Guo wrote:
> > +/dts-v1/;
> > +/plugin/;
> > +
> > +&remoteproc_adsp {
> > +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp0 {
> > +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp1 {
> > +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > +};
> 
> I don't understand what does this overlay represent.

To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
we cannot apply this full version overlay but a reduced one with SMMU
mapping for remoteprocs present on SKU-AD only.

> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > new file mode 100644
> > index 000000000000..be1048f90379
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > @@ -0,0 +1,7 @@
> > +// SPDX-License-Identifier: BSD-3-Clause
> > +/*
> > + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > + */
> > +
> > +#include "nord-rrd.dts"
> > +#include "nord-lite.dtsi"
> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite.dtsi b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> > new file mode 100644
> > index 000000000000..72988aad5fb9
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> 
> So this is rather nord-sku-ad.dtsi, not nord-lite. IIUC, there is no
> such thing as nord lite, thus if this is accepted, next commit will be
> "nord-lighter" or "nord-lite-but-differently".

Fair point! I will rename, and we will have these dts/dtb names:

  nord-sku-ad.dtsi
  nord-sku-ad-el2.dtso
  nord-sku-ad-rrd.dts
  nord-sku-ad-rrd-el2.dtb

Shawn
