Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505256;
	b=Gr/qMPGInhpZo1vXotW0Vd73WqHphRiAnU7bPxdhJcEj47O0/WsPMMPa5nykq3X1YmCk
	 UL5yKx0TUtwy1h+DTpGb81KI0zyzPGrMYVc9/c31FlVCwKwe33xNEgHWImffQm7vAWkUJ
	 Bj5nzYXWypIzLTSGxDM6xyOYPca8hvmcoSGVOLd8czH1f+pXbamw9c6nBIbo0hUWMroNE
	 6L5sYb9RE0zJ4KHdZDj3rQjN6dcAH824oSrvHWSO4QlvzlZ6LZARBfeMC1vOH6+IVvYj+
	 GbgEaRIs4focwcycMrlCQDvojYUrl1dqBG95kdHMnngx8gXq6qRLBiF85eGuvKK7hBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
	b=ebPGPjW+c6c9lU71yYf4ATr4ILt8CbZg3bRvB4qxSzIVdNwlxhjIygMnMlUM4xAPQhVM
	 aQVxw+2wQw5+OV5X1UDwdRZ3zD5ZHi1W/QoTCdfzgo1c0KLuAVpmlPHOyS00WS1fpKXZK
	 ibjDF//HaMaBnboIZPry9l3gK4ZUl/eWabolCdaygX2fSVGfD6+mnuc3FSLUYwW+K5w2G
	 6fNP4u6V03TddECOiF4PT3CCXQAuI1kihzQXlAyYU8j72zOdrAovZSnkCO7efY2SUdiFO
	 AnqWBptCoQSGKV5PYial1M7gOSyWpdsNd4ka4obgC8l5TLQp4wiHC4eKM1I/TvaEgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0kzsiQG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9929606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9929606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0kzsiQG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoNKM1239989
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PvfCCKVkI25sjkHNG5LNdHrM
	P+5Ozgd515yd9ComIGE=; b=l7M5piP9rywxR64I0e6Vx3xe7toynKP3G1xvHnVa
	yQQuAL8MP0ywSH4JzUA66B1wSxFtasEbkoeBe6Azy8T4XGZKp5nQqiCdH86o1PWi
	ZpKOLa/9BdI0fiWEt6R7ULuGXEGwdmXclexQWb1ftOdsk+qEswWEP0uy8djTiDD+
	WjOkXH+2BQXZx+qZzxkNJKOjWX6SVX8TcCheOb+rWBBvJyCCcjObTTuqOS85IjRR
	Yf/NLL1G7bSBw0ncsIw//SDVhyH2C54RM8ZJdk4qphZHPsVX2kL+K0fn14vzEjox
	PeBSBrEE20T2DCC37jiYDb3MCkDbF6OHhyN4qZStH0sB7A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegd2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:00:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so865454a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505254; x=1798110054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=i0kzsiQGa8avAali6lWwCHOHOClM81zOCck8+excnmAIObKMhTss0DuKwUURKiaF4Q
         5PBNhwof6bSMs6zQvYYzUgu5vKBk6pvjuG7i3xQYNm0RFOlSm2JibnSW2HiNZYKSMWWR
         ActCS3PwQyT9iYc8p5Ays8h1368e3iou9cRDZLMYUKrAwwWD7BRlW0i/V278xIaJe06A
         /0I0tsJ4Nt3pl6m4EPqY9wNXwiC8+hJZV/8/K1xSfNjYKC29TwpzK64eUOZZKd1KKcYT
         8ZVZfjVtGI4ZWSlWnmkWhxc/gK8opZDcLq7JhJ8XWx5YUN1sAQ31HOHdv2VfGn4V2PiO
         MYGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505254; x=1798110054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=D39PEVF4mg95w5YhAdQM7/NkVclbFA8XrgMCiYN+mkUtucaO210/JoyONC3/nXJIE8
         RSt40apuikBfEjEFQHyIMV4P7rip9CSsq1mZnPt9kERCAwYcYcD74KOVnFP+X+vcsUKX
         Air9XcmCNAFzLDj4l2K6smvNfnuMjFWHXc2zNx8FJRtitWA7pGwIVu7ORMB1A7xf3z8s
         jrJgiX7uqSVx6JTLSWPaXgb6b0byAEEXSaBKoLxpvK7A2mN93HRUAxf6lI5xiEHoIE9l
         HnBl5o+S5siwXuLqN/sI6zMr+9dcKcbRw44NViLa9GiVcBFCumHvG1tHif7w7CM/0a/i
         p5qg==
X-Forwarded-Encrypted: i=1; AL+hErGmRTXTRT/yDHA//v60xx1pIyVFXMg8IKApSuIC58+QbwhjNxy0SRdaD55YsYXPsPzdeV5O6CO3AOFT@vger.kernel.org
X-Gm-Message-State: AB4q+uH95x9SbVykskARuerHsszFKN6wmZ3irT75+4/OsBxwoR+ZKJ3t
	ec8uJJgbpmwgD4XNDrn52zmtiebUKI6eKM9eYWXyhbIFX0O2oV0PZdVbp/NZcUDt+OxMbzy7zAN
	hI/FYr4RIlO2RiMpeQy85pV84SG2GUlodqlSUqgy4aWqEtRjgPZuejxN1QK6D5q+D
X-Gm-Gg: AZFdTZf+ALkglYvD5VTk+GPjBRC8l82CeXVpShlnJcNlHYG5z11TSPLd2+4NxvG4RAk
	cLm53pgbmhOMYkpLPXKVcuRmzyrfShynEqF5viTNf0tkVQ4LSLjDrLiZ1K12axCHZj4MGBDFlou
	s6DzZWkenAcPPMPlz3XsIB93Wwip4oPa8z0Ms9FLhEU98K9BG6FJVKLpzBYJSLV52s7EEYBfZYz
	Qtoymp54Yp8lwQlOPv84wPX6HAeaLqZYgouQmqzfR7CwDGaCR0H3L3C2CYp+ryNL2gh7iwonohe
	f0v1Gw29iL4FKMcc4BcHXhwe4OepK6UTc4VJ8gWoHOXnrtxMObJN7FTCGuBlqfphykssYthLH6I
	gnXRg5DaACJSkmjEZaoxPVC5xvmBBqpvyWOH3Op9BTOCfCDYxEPPHEIQdM6jU8NAiyM10akvzY2
	q8qVsnkLFqEwevTTghtw==
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161404a91.35.1797505253566;
        Thu, 17 Dec 2026 03:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161370a91.35.1797505252941;
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm15464055a91.17.2026.12.17.03.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:44 +0530
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Message-ID: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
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
In-Reply-To: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8/nj1vSiIFew
 my9m70CTlvt57BOVd9v8yTb+cyk/fA1qcjYkm3XsvB+H9GOcPxmxA0bR/NzABRWUETxzRbCdtIG
 9inMpfKdELqF5sPXv7VFprDZowhXe0c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxR7j5X+r50bg
 FrXNPOOTCIht4gpLA+GjBq4MBfJ7E91cT8nGil3gFbAJEVzk9/mvuHLOq66MOjL5J8hCuRQA76m
 O9d3bzNb63LBchXyNATcjWBAAHSlMW6lDAPP62rg3xCC5kLZ0cVKvQJOJoNzul172JdzZJWpJnJ
 ePW+A26kRMsqHDeTz2JJAOwvBrzF6tI1pmY+BUCwIX8WKEsHEc6Gd8t3KYD1a7JO5Jd/pybFlG0
 M1Di85MEuPIZri+8v0qI3JZcB1GTyPRDl8lfutR/oArxnyfqLZM0BnhaYUu+Te47LX7QeFZx5Qv
 kDRwn2yuziimoGuUif4fus1chcvUMvAhK7z7ZxEWXd8zjqtYOCgcjimMccw0e4/NDXdSx1QHCj/
 DQAyznwpcwF5ZpQkYx1Nh0sEu6hn4eHC8/UbEGQHHkIlJcICKBB6J2f33b/c3BnG1T3+xeTfTd/
 uxa7OgrfQDG1jV1UzEw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c0e6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=CoI22NZCbBiBGQKEAIYA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: XdcpZyFCEww2RNuxbTn3WjYO0COJ05xk
X-Proofpoint-ORIG-GUID: XdcpZyFCEww2RNuxbTn3WjYO0COJ05xk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > The driver uses the presence of iommu-ranges on a context bank node to
> > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > the IOVA ranges the IOMMU allocator may use for that device; any range
> > not listed is left unused.
> > 
> > Add iommu-ranges to the compute-cb subnode properties so the DT
> > validator accepts it on context bank nodes.
> > 
> > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > allow platforms that require 64-bit values in iommu-ranges to pass
> > binding validation.
> > 
> > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > ---
> >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > index e945c8ba75e3..f4ca9a767255 100644
> > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > @@ -73,10 +73,10 @@ properties:
> >      $ref: /schemas/types.yaml#/definitions/uint32-array
> >  
> >    "#address-cells":
> > -    const: 1
> > +    enum: [1, 2]
> 
> What do the '2' address cells mean here? The context bank nodes are not
> directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> matter anything here.
> 
You're right, they don't mean anything for the context banks; reg is
only the context bank ID.

I bumped the cells only because iommu-ranges is currently defined in
dt-schema as being encoded with the parent's #address-cells 
and #size-cells. The extended window starts at 16 GiB, so it needs two
address cells, and a 1/0 parent has no size cell at all.

Would it be acceptable to fix the core instead: change the iommu-ranges
definition in dt-schema so that its encoding does not depend on the 
parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
If so, I'll post that to devicetree-spec and link it from the
next revision of this series.
> >  
> >    "#size-cells":
> > -    const: 0
> > +    enum: [0, 2]
> >  
> >  patternProperties:
> >    "(compute-)?cb@[0-9]*$":
> > @@ -98,6 +98,8 @@ patternProperties:
> >          minItems: 1
> >          maxItems: 10
> >  
> > +      iommu-ranges: true
> > +
> >        qcom,nsessions:
> >          $ref: /schemas/types.yaml#/definitions/uint32
> >          default: 1
> > 
> > -- 
> > 2.34.1
> > 
> 
> -- 
> With best wishes
> Dmitry
