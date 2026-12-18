Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565333;
	b=bMrN0KCsrJYaQEcwhJL3C7mV9CcxetTAYwnZFNckI8YVlXG+ZD0TZpqMP15l3ax7hRpQ
	 +vioHhFDesNntCRazAd39ShCsn7xH9+wx+MUsd4+E7bx9kuqmVhVSXkM7vwZWgfK/cPC1
	 qDfGRLG6vSFDsK48ROLvrG9FFNCZiJMMFFJKrAQUJ5a9EYShIvvtmf1uF9KJMCqyBpA6K
	 gttICTGehRjcNhulPOj53zzd4EB3ergOK3Igqow7luxDDHIhMLqnG+rH0a6kcGPdRgvhm
	 B4YUroNvEk3kf8hfj5uUaSsmY/bHoHSMh/VNeLXLL9IZvL1+tCvHgHXPRy0NDvnqhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
	b=cddhPulOLNtbKE9OtGs10uYxE05vv7Cbbi5h0kj4qjzdWaiO1/qRStKuv+vIkLmqHJO6
	 ABuI27SnHOcsN34pSJcsXjIVAdY/D6Ih3TM4x4KVPAd4Rl1mxyp8qVcVHFeKmfMxCUuIJ
	 sVbYjAELDw4nSoXkx4NFJzJ8kgO2YbtjI7YrLx4aTBGSK+SBrYSqMPek904v+ygOWo0jR
	 BGU22jKPLnBEou4sbpSk8t6/RAH/OCSmSwzMaQZSXlq+tyQdl+bBUDmZEi0Q0azLnUmO3
	 87mRPTgt+9fpeudjnLUOzh8eJPkAvLkp9uy19D2/qUEVbmQh1re4rHBv1ouHacrOicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNClisGk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCtor36Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD30606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNClisGk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCtor36Q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dwdT2328074
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:42:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EjpPqBwK66amVw+3gspNt9/0
	S/JGdI854u3FZsMFGuo=; b=WNClisGkIH6PuJzW9ua0hZRs5H6UKDuzb4p5uWMQ
	cw9VIlaCnmgO7oTm8ihLJCYEryFBDfaVDDPCagNhJlnamkju4vY0PS+Z6Mgk4rj7
	s5Cx7yDSJMYHieBObkDaeNIW6rRfIZ6rZULqyO2TRdLjlkJNdRHD7Ht3hVOugQbH
	KH997skRUsqkSTzAqc9JMb/jKfFcosDKOZmiIYjDJSfdxuSAE7eXbuxHO2BUfV4Y
	ucK9wxZXg6zOUWFdGPtmUT5PMklhKak2GJTl5cNX7+xBRsaVut87OpTgylUuRkAp
	DHya9RBHQeJk6fIuhkrFoN2EhH/yHAiIQpGHQwLYnCWXng==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3v1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:42:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94d50bd21f9so339793585a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565331; x=1798170131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
        b=WCtor36QQTEh59a6XPxsYfpD5Wmn+/TYwmiRx/HTD2c45CyCwthycwvTzLB8ELrht8
         ZXsHSg1SMOz0nahmGWd3inuKJRcIIIWULlU5P2XqcVrcZf2VrQWF5tm+nLy7HQR+05uz
         2ocuCyg9WYGpKhqIEKaRMi41ryJP8IUjNix71lpBMDWyUNeiVcgiFEDeRivafw7Osu5+
         HkJOn/zlr4i4hq2d/KZ8SRJHWhx6ox//yc/ndGl2/A30WS4l4vSxssaI6mB6WhIaHB9x
         1ArpXKMJ+egfARZVKxfr8SoxpWfCSwzLYDI3/y3xtTc1J3Vl6ARlJXeVkXKH2WERl3KP
         xT8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565331; x=1798170131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
        b=iIS1M/jcOpsq5hCoihNN4PE9yRiyaAPrXJrAymB9wrG6r1chPEsmgSqihqtfSX6VXZ
         kOEaAl1z1YMzTneeNhmT3jzJsxJbXvE9yloafTnym+cfC7MYVZwsjG0PoDzRd1/CoLur
         MaNKc/CsEfTUzDXyqdOuVgU0EY7r5XobILRZjeUuZjprRqoZ2BcQOrlsvPVaDkxnnAZ9
         zi1UQgr7qlHheyR7BAh1GQAXljMtfaMZQ3XsUsBU2l6RFrKRju6z/6Xg0CCY09C+OoHc
         MFtW3NwhlYM/s9b2c342Wr3s0ja0mzEdV/Qfa2CAWE/tWsnVQW8WIHzU8bkxi9C5kHJt
         8ErA==
X-Forwarded-Encrypted: i=1; AL+hErFlKhS7/y8fVjbXcm4eYWhFv0mtr1CrouATgp9tSeOHt+9+nftRJ8atxgpUJHdrEkhi1fFybftKUiYH@vger.kernel.org
X-Gm-Message-State: AB4q+uG6au1HrNkRp8PXBzzyPFs6fsNzSxKXovd/kl1Qwe0VFATPXHTT
	9IplwswPxaJAUzt4W67kWOm40wz6whChKlLx20qTX1HLdTAU80Z1/kFSI6rfr6i9IeuDf8mlHIf
	lSC6GUdSvaKKV5evg7tP25ZJEREHLBPyao0kIvKv70Vt5H0t5xW0rlllmqLhlHRgL
X-Gm-Gg: AZFdTZebQtdTLcmjONOtFv5/p23gnblav5L3MN82cKZVxZSH5wIoIffmywNTzvko482
	YZQE+67Iusan4XWB2Frqofl+nHaSAJc2pSEJ8lrmoGZm0cwSwnwxsZI2Pe0QfeGBXGCsLyEqAx1
	9+6qJsFtCtnzvtSuuTiPN3tB84zYpAaiXxVAQmYPVPvrGxswWHvGZmjFfvGr1MTKFFstVc/86iT
	PiQM9VhJX49jiwLB+nXa7kEAs9F5xZfYwN3O6j5EsrwQAJVj6eY1jRn8AT2JK0BJ7yyyS0IC8aj
	ouA9aAjkN9Pnc/FmwUlgy25i8OfQKo8gZ5MKJjjoMnU/YLeL57Om+jh1MOtJv3FfgT50eAhw8LY
	1/S8L7VKb76FU1W3F6MOTATgZ+ANlug+eUO0tgQ6RUJX5hlwEva+FpZbh0CVKxRvP8N8zDtWOJ/
	XFfx4qm2vkdmTpZpRVhphPFtzAVW/ADpDzXZTDfoDV71y2+Hs5TM5NioeX/3X+PYhA0Hubnl1F
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr775547285a.81.1797565330666;
        Thu, 17 Dec 2026 19:42:10 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr775542485a.81.1797565330146;
        Thu, 17 Dec 2026 19:42:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5476b6acdsm1888122e87.61.2026.12.17.19.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:42:07 -0800 (PST)
Date: Fri, 18 Dec 2026 05:42:04 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: misc: qcom,fastrpc: add iommu-ranges
 support for context bank
Message-ID: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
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
In-Reply-To: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
X-Proofpoint-ORIG-GUID: cX1e17n2U77lLVP5C7Tr9q_GjGUQj6ye
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24ab93 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=poA-x5fWhN7Hkbmk2BIA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: cX1e17n2U77lLVP5C7Tr9q_GjGUQj6ye
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX0sAqlDFTJ327
 UlOuYBGGhxBHz3cCudtPpleUog/Nnj6Uiu3FLEbE1vws/d7GKPatWHpmwIEHfT9uSgLP7H2vOWi
 YAD6QK65LzD1XdTs+EsDLdM0+Rg1BoUjJ0hpgcQ0gxYiKTAxwnOvJamcV1WcdmuBlSwCTKK8k/D
 XP3cyZSJybudHmhkYkSfaTYk+vIHpd8uabd6PuYOiBSb4W0XJeZLipeStaKddd6tX94L40/0UXi
 NLpfmWpGfiKJbXAhcsmoVo6k8H45LT/8BuWZuoE7ysrt8VOOyQqI3d346ETLpHpyadCi4LiuNZi
 Xc8ww/LlU02M3tL/RYj3sPKav3+VRfex7r/Pe7YL9bopf50MxQa/gzzNcsEQH1nM7Tlak7oDFyB
 s4I2nwyISoejRoAxlA9OWb8er7YsstPPYJ4NH9NwFOG02vPJMR3t12R6q1TeEle7AuFdPlS0mIG
 lYp8d+5gXv2mZ+kW5sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfXymQT2eyhl9oo
 /GZPgODgzag7InZOh1djAqKX/VMPG1+mlf91NDpiUvQe7568ZI0lgNLsAgN/hceNpxDH8Vjg+pW
 KAAuk4LBYhn/VLBnQOQhOgtoL+k8/n4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180014

On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > The driver uses the presence of iommu-ranges on a context bank node to
> > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > not listed is left unused.
> > > 
> > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > validator accepts it on context bank nodes.
> > > 
> > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > binding validation.
> > > 
> > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > ---
> > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > index e945c8ba75e3..f4ca9a767255 100644
> > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > @@ -73,10 +73,10 @@ properties:
> > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > >  
> > >    "#address-cells":
> > > -    const: 1
> > > +    enum: [1, 2]
> > 
> > What do the '2' address cells mean here? The context bank nodes are not
> > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > matter anything here.
> > 
> You're right, they don't mean anything for the context banks; reg is
> only the context bank ID.
> 
> I bumped the cells only because iommu-ranges is currently defined in
> dt-schema as being encoded with the parent's #address-cells 
> and #size-cells. The extended window starts at 16 GiB, so it needs two
> address cells, and a 1/0 parent has no size cell at all.
> 
> Would it be acceptable to fix the core instead: change the iommu-ranges
> definition in dt-schema so that its encoding does not depend on the 
> parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> If so, I'll post that to devicetree-spec and link it from the
> next revision of this series.

I think that's a better approach rather than writing zeroes just because
the tool or the code wants them.

> > >  
> > >    "#size-cells":
> > > -    const: 0
> > > +    enum: [0, 2]
> > >  
> > >  patternProperties:
> > >    "(compute-)?cb@[0-9]*$":
> > > @@ -98,6 +98,8 @@ patternProperties:
> > >          minItems: 1
> > >          maxItems: 10
> > >  
> > > +      iommu-ranges: true
> > > +
> > >        qcom,nsessions:
> > >          $ref: /schemas/types.yaml#/definitions/uint32
> > >          default: 1
> > > 
> > > -- 
> > > 2.34.1
> > > 
> > 
> > -- 
> > With best wishes
> > Dmitry

-- 
With best wishes
Dmitry
