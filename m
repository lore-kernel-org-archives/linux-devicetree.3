Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579330;
	b=41K+THt+CPsmnS4zz/qfbdn7gy6/q1iBpH4ffdWdRsVY8xAvi24cvSpcRtAFXk4i71kh
	 HKQyJKckG+z00AvQdaj+7cMqBUj2/jfiuJR1oiozxRmqf4HEAthQigYbaEbKJPaiHLgB/
	 0tXuO6s211w1BJfr9fktrZZXxl3eK8xLUi19bj/4RvT/4ek8xMoFCihvupEb34SmnhpYy
	 qA+3Ia/ZR53DBcTCWOD/wGQYgxZUH3GYZEBZ1GbJ9tA0S0B6typSEfFDoGDDHMW2iBQ+T
	 avcTd0qMGFEoHepghZ1UhLGRyCZaaoZbZg4RseCoiOgBe9iBjjSb9jyuuAqYqDyfOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
	b=ULDnGCN6uYPEYmwSyMbDsIF2dVXnnDrR1h5ggnW/wuw2F/cGGV7a6XH77aKRRx1nrtAc
	 2XjlDH54sP9kyOWBj5sWHri8fPATfA5Qmmz7Gaq7KERKs4fPDaHGZ9c/pPFWVeH0l+7sG
	 6SfblFqQSgryjoogAEzfQcJfud32kIbiPoQy6Ab4kgiB0tJxL7DSGRv4L6U/f9BYsbAbz
	 zR2tAAP2ZGNEvuAXAG+ob/Ypzde/kQIRrckhmX3lhvhTt+ec4mKSw7XwJ6kdbEZ6NjXCY
	 LwpM2COqUcaK3Cmalt7BGyWiiDpuFxV3WupGLR/Mp+k2N5znknth371Wcqi9IAN5BDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH3JrUUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iFk/qyhb";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEFA606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH3JrUUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iFk/qyhb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvVF1844570
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nDQQFiuFNr28Ox/vNuNNDpLa
	Hne0gAr+nCNsD4baoXQ=; b=DH3JrUUbkswqTnhgONJnXdVDEyqiv2ndvDXjbhf/
	ZilhFtW7VTXk3Ie1ATQfeaRgaF67v6dRjCGjjxslnS+4f0b6DZKzMahogQ8Cp6QJ
	/e7wQl8SK6u0wbIlicafTSHUhrY0UrJP5bkjkX84YfwZlKAJIabNF95lZxPtmdXy
	RnCaZ9Z8qd3zuO5NU4tXBBQ+RetsUvfN28rFy8Ufdy5CFszpi1PZ5UHAcTb9Iw19
	0gaj+cwvNWieXkMe9lY4t16wOoIHsCpS/pGnKFgIivUPoNyhlAo4uWZGeyq9PNHc
	0b+m6zaUhyKv4DeKAAJ/5x46BfzGyaKDZ+EJmTWX+rBbPA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp097p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1236512a12.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579328; x=1798184128; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
        b=iFk/qyhb7I3OpRhWGefrYTrm24gzmKYDJdD6xJQ5KG/FxeNgBb9CoqlUqJvLmLdCw0
         6dBSX8iGqMGmsoI4Hbqf8JJeJAAdSmsxleVdqPElvgOyCfoLmY1FL+R+9vlhTqpw0gY7
         wBMre4XaEL9YwKri0/VmsDfRSlG9HrMJijJJkxFOJA5g439/L2++B/FIeDFDZL68bd7v
         T/kAB/nflmb6un2G7Ymy8fSy8mK0k1YQfSinbdYTjAFu/lhLr04X8Z3Rkct1qhd824uK
         VycfWn9S4A4+vv83bYpsgYAj1LdoU1K2RuWlquNjP/hqtJUcWxay1fBrSt7MO/AnO/6D
         Ls4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579328; x=1798184128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
        b=vYCwjn0Twf4eF9d3reI5uxbfLhwwG/xj+L3Q/IMYx1ck0mrcdUYpFQaNQ3FG5ShKg4
         qrq5mg/mVIABww2+TmldrvmoEIfTQOhrUVP2/OO1sN0V1PGrvD2N59um9d0YMIi6BEMx
         jqNo6VZZn/V/s5L42JbOKUFcSx2ghCt7S8RFjlWiQX2i1JUs5CMy6nA7BZdASbXcTWAk
         wYbIelfpNRfRGBohAeb17WWpDL6orNIxGLwv+zvO5yOQf/SefnISCzGKulsE8F0q8p3K
         kYqIoyYK/ErnDMWyThL/zXPk7rjb+XrO8D8zpqx9TwPDTk16LtNt9bRH3VwNryPFzrv0
         JCUA==
X-Forwarded-Encrypted: i=1; AL+hErHqRfgWyjZeyfmMRDO/hbX5JADGJzMQgesGdKM2A/L6ieZ4SywHnrOE7j6ku0UkD7HGy8gUqpBsz9S6@vger.kernel.org
X-Gm-Message-State: AB4q+uHxX6G+oidtPVGdHnMtvQCjBUnYD1llxsax2De2kQlCPUtrEBjq
	IeaT8U2R5pf7ZJGjY+yx/hhFRPQJ27Yt9CcwxQM2Gkramz0ZkdTOfw2RsTJMcAqHdfJiNXcK/gM
	Bh1CZ8uP85JJE7jZ/qBvM+/GgU7FK7DU1unOLXtTegEOwVjHicPFsOZhBpcUQn+kj
X-Gm-Gg: AZFdTZfCBzD/tnLgT9ginq1PRIysrUQ5HqYIwo5mLrCsmqXpQNbERasIAbOOyYuOZk2
	g4Ec9TTrK5rViwPgXB7mrplb8mINM8W4G1VVzoCh8cmR2EmGPwpwA+Zj0HbOA3Fke18rBBGOdX8
	PpXXt4i6ftZHiIEue2KN6s95JKzoLjfgJRdehAWMpYTdbc6+Mg4k8cTTJjlwqhRzYj9jZqUBRwn
	w48LrSVMaalUPW9SjOII8Ehag2YFCdM7EZ8Zv+kv8FOUjCpQQ28UeO9nETFvD7fPIv9cNX+JmZI
	IoyWwSLu0SlT331iPn6NLfXKiV6z6vE+K4xVF3UKx/GwcwJwGOxqr1XGqF8jGFfGREhjWdbGRAZ
	M7VQ4pXR8MJNTYxdytVFw//1rFnkQ8TmXiCJ6prV3d2MKsGn752hn8EYQ99rBTz7Oe0yhdcaAmx
	qtbMsYgQB8rZ/oJdtLdQ==
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id 98e67ed59e1d1-3b97013afc6mr3172414a91.16.1797579327985;
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id 98e67ed59e1d1-3b97013afc6mr3172377a91.16.1797579327253;
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm1411794a91.2.2026.12.17.23.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
Date: Fri, 18 Dec 2026 13:05:19 +0530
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
Message-ID: <ayTiN7fVtTz/tgYt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
 <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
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
In-Reply-To: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
X-Proofpoint-GUID: -pKoGzf6YourfYZ_T2mLL9DqnX3mdwAf
X-Proofpoint-ORIG-GUID: -pKoGzf6YourfYZ_T2mLL9DqnX3mdwAf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX7g+XGc6IPs92
 lyFsVFBmZVzSWoqP+3xDYpTcwqzxhd76e4SkTpOsTq9zzzgFTNZRtf16pXQdIDfzuFaHb7yPh3n
 J7L7Au+RjwVGcbLbNvOeIP+VhH5Gh+5weqEYNO7aE4biy8fZhzP5JMs6qNv/h4oQ2HhOShv18DY
 LBNZ0e1/hKPnwqp2XKvqJ3vIVZWT+B0nQKRYBUmX0APojmP2GUA4aJe+v2gJ2ZndbJ9CzBlCA6f
 WgQ7iir+9DHiCrm/brdKXRjjIDbtKhJXFdJmJLz4t/RWzf8BOstQE3/Qw/RHtH9zXGyO+xDI86H
 eLeg4FThVlxe7nOihD0Um4t8jMhBJoGfNdZJgzziIEjp3KOBEznDJ7+3morLVy5RifLcMex1Ku7
 HqFiYZ/VwPWb9aTSo1wCVNrYZ8hgIoijPnTd1SrC0gDQeHrfyuIR7OygWarlzisTuoBeiXjOB1f
 zqD87f+yErZ34yYTV9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX9oI1aZ4Dgluo
 pfmRL7Le43SPoIE/iKqZFyfhCUpe9ASF0/rV4LMIownkfQsdGooQ+PAYXJ20ikacfT9f7cu8I3f
 OPmLogr6BSwutnvVlnoiMTwMZml6JBo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e241 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=0F2k2dSXWzj-clFhrPYA:9 a=CjuIK1q_8ugA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180029

On Fri, Dec 18, 2026 at 05:42:04AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> > On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > > The driver uses the presence of iommu-ranges on a context bank node to
> > > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > > not listed is left unused.
> > > > 
> > > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > > validator accepts it on context bank nodes.
> > > > 
> > > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > > binding validation.
> > > > 
> > > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > > ---
> > > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > > 
> > > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > index e945c8ba75e3..f4ca9a767255 100644
> > > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > @@ -73,10 +73,10 @@ properties:
> > > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > > >  
> > > >    "#address-cells":
> > > > -    const: 1
> > > > +    enum: [1, 2]
> > > 
> > > What do the '2' address cells mean here? The context bank nodes are not
> > > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > > matter anything here.
> > > 
> > You're right, they don't mean anything for the context banks; reg is
> > only the context bank ID.
> > 
> > I bumped the cells only because iommu-ranges is currently defined in
> > dt-schema as being encoded with the parent's #address-cells 
> > and #size-cells. The extended window starts at 16 GiB, so it needs two
> > address cells, and a 1/0 parent has no size cell at all.
> > 
> > Would it be acceptable to fix the core instead: change the iommu-ranges
> > definition in dt-schema so that its encoding does not depend on the 
> > parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> > If so, I'll post that to devicetree-spec and link it from the
> > next revision of this series.
> 
> I think that's a better approach rather than writing zeroes just because
> the tool or the code wants them.
> 

I've posted the dt-schema change for iommu-ranges [1]. Could you please 
review it?

[1]https://github.com/devicetree-org/dt-schema/pull/219

> > > >  
> > > >    "#size-cells":
> > > > -    const: 0
> > > > +    enum: [0, 2]
> > > >  
> > > >  patternProperties:
> > > >    "(compute-)?cb@[0-9]*$":
> > > > @@ -98,6 +98,8 @@ patternProperties:
> > > >          minItems: 1
> > > >          maxItems: 10
> > > >  
> > > > +      iommu-ranges: true
> > > > +
> > > >        qcom,nsessions:
> > > >          $ref: /schemas/types.yaml#/definitions/uint32
> > > >          default: 1
> > > > 
> > > > -- 
> > > > 2.34.1
> > > > 
> > > 
> > > -- 
> > > With best wishes
> > > Dmitry
> 
> -- 
> With best wishes
> Dmitry
