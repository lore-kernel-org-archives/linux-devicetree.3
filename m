Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392038;
	b=Mcg4YnYpEWWvlkkJRwyjKccw0M3Rb+lmb+NuBio3aWiLFtcjFK9UFIOb5MuUWFHmjRwk
	 3iIG6lkBe1YCZSgVqnsjV8wlbiik2Fh944eGkqHsEMPxiPPZaWJXrut/ldrX+4nrq66bY
	 px5jkHIPl2bZP3kKC52vCHSBZWoNLluqGlzxHUnMxJisqCXoZF/99eyC0klCpIKAIThmk
	 8O/crpe6Yw9nqF9t+7ywf8Fc7C3l4ahelUqxo9Y/x3+5w12SVkYyrg8RghsOp/hoGAzWh
	 WWanVZVN9UrNb26tMVUxuTZsFiJLm5O2/pJ7cBmSG1jXWRCJnuRXmOKJOcN4NlolISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J3JkkuPdJNO14WouLim8wAbCt2HvEFLYcHu5Nfp/N00=;
	b=yc1k6e4ZWbq0w6HNzXIoG71+XyiJ+w3GHpmP5H8bpEg8MONFvK1C9MhMH18uV6mv7362
	 ZeqwQVTb5SC3ad8+iQSVYU35DrHAggeoBbqdTsBNys/LhwN5pohlpUCvRDYT16rjkyvHe
	 flVdyStuhqNrdpt7GKCpSR2u0FCse2Wm8FRQ+Arh3fuKEXdJ5wETUcr1GPDK+prZMQW6d
	 cG7ibUJy9mdgfwLWYNnlDjjLwrZ9qe9JrKJSiAtAcIZlAlDfIxd78KhHsdaHIK/yIq/U9
	 HWRefIHi1u2PF+U/UPOYQVXR+uxlEIvXVb44KGlT6Dw0bvK9YkItPn6SLGoGBvZAHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gswxyTx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0cy1Emm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A53606A680
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A53606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gswxyTx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0cy1Emm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BHvXl3128456
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 13:47:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J3JkkuPdJNO14WouLim8wAbC
	t2HvEFLYcHu5Nfp/N00=; b=gswxyTx3SetbYe8XxqkLu+t2esZfL1NxGO2kulWM
	iZ/uCvZp+uM5Oz8RwPXkdaioPJxIQoD7Mt0kdjiORh3DpZ4S/NioqhPgWET4Q7xi
	xKREkLr/IJSSfwmFSGYJwg8r7dmQ20nf9PJG6nQgeTv2VdJ1WWuJla7qG2mESJOd
	yxwt6EE8nmjsfNaib5+aWgvac/1OHHn2DBkAS5v+G6RG4xgNmmjKUG8XwRJJrVch
	TR5ZdytwQ+DmxHOUbTfgJeS3w3Mw40CUxkEEU0HtnPNUrZ6HrV03gynzKVTNbmqQ
	2jJrUwSizZKAedMwS9ljWTNMKNs3s5r4OS/S5NaToOPZnA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhfj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 13:47:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f20addba1so143138085a.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796392035; x=1796996835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3JkkuPdJNO14WouLim8wAbCt2HvEFLYcHu5Nfp/N00=;
        b=i0cy1EmmNsXnqu5iPePMnDp3YI76HUs3Mg5ah/IBVdjABG1uzOQBVQ4ECXdXUACLZc
         iQuXZ81Buzqfuo3AiKurzCLOIbnCsz2Pooyli1huB4mh9hD7Y+TEbdeloSlkeKZvg9EO
         ShfrFVSyIVzpi1AuoF5OwC23Og01KN37iLjSBFi8eUbOBLLgMyFnA9VUo06tmR8PBf09
         wO0MnDkrHOnaJ5m43mlyqmGtBogWoY6q1b/bvux7cr7qKgteUpPlC49RWkS3KQrkgzEk
         qMsaT0r23cusgwUrOqXApEjNSw436UxYf2aoODH0OuTdz9E0o30SMs6fdbvhManh3Ey0
         tx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392035; x=1796996835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3JkkuPdJNO14WouLim8wAbCt2HvEFLYcHu5Nfp/N00=;
        b=TGsxKh+aT9/3nhmHm07F2rMettgKUwecX74Z56m2CJnuR6gAbC2slLG2RvBWf54oHi
         yjF1k4rP4liU1fmaac9ZLJTBqNHyQiKBMT2Pc6uRV6ryEYNP8qzBFANov0c5XAStKAAy
         AhRHA28KMUWd9sO8XjiJm4QszwOa/tTolvoeeVxu9KLp1kXT2i2xd5IBM1oi/0+ZergT
         n4kE33CuGe+Cp17ShJ4HOxs7oM6ymxXxUm6Jfm9Mb9kUgKjgToDxilzRrllD/E17AqFh
         VGwNSLpwb51nO8tycr/Ye2R1lx2NJElnJ5Za1AiKhBDK4MoIAt91QmchqiQXiWp2kWEr
         9+bQ==
X-Forwarded-Encrypted: i=1; AL+hErHH8HxwWjsZQNmartCYl0g7Hli6YL+nXMy3RXh0+V6UGJr6m8KmjYUuOXJvPQnPpDXCZMEPeBROFHEx@vger.kernel.org
X-Gm-Message-State: APuU4Z80v+9rpq14q2Tgh7hEvHVQ+Saf5dVPc4u1odyd1HF4WKaXqvfC
	MGVyMpDKZi8JTI65HW16+ChB+Sc5xiEfalo+3ebuRSTUTczNUu38p7HFe1mCaEv1a7gynP2E+lg
	NEkLwOvQz9hcW7xcoHxpFWfujFjeCuE6Gtvdta9jQjnetrG0ZGDn7+ZiSXjdqIsv+
X-Gm-Gg: AZFdTZcFef2ckrx13+VQkESPW0upDjkxrE+DGTByBpleai5sBDyckYELiuldgkF54Cr
	Ut1Oigzu2A0XaH6Prbden3MCH5T6Qfv/oQTbauWGu/sBLqxwCVJHrXFzMVc2QJu27eK+K/PgfXM
	DTmACUC9Oiub/rl9NMBHJhxbJcAbdSbQbTWEGqG283Mr6LAoSAMI7SxRZ5w9MuvofPMlLD3LkXy
	J0PEB6NXgnu79dxsuwIN2p0ytaZYcwswbZpLa7hmzdeLJH1eQa0eIesqbgPYdn64auaQm8zDKNb
	+4TE2S6AQ2Y9CBKf47YItXHTTaliRUw7BYOaoloMAEEC76iDpc44cWWMkYvFQ1KFM2pkerilO0L
	lAer8o/7L/ol/lGSvlUZoAYDMcY9vOSLKGxTEd7Gp28nTFpucj7tssLTsU4jp0A==
X-Received: by 2002:a05:620a:2843:b0:93f:3163:3e25 with SMTP id af79cd13be357-94a827922camr266487785a.24.1796392034613;
        Fri, 04 Dec 2026 05:47:14 -0800 (PST)
X-Received: by 2002:a05:620a:2843:b0:93f:3163:3e25 with SMTP id af79cd13be357-94a827922camr266481785a.24.1796392033940;
        Fri, 04 Dec 2026 05:47:13 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm168795135e9.9.2026.12.04.05.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:47:13 -0800 (PST)
Date: Fri, 4 Dec 2026 14:47:12 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
        daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
        marex@nabladev.com, changhuang.liang@starfivetech.com,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
Message-ID: <axLEYEuFgSBOiSkB@lore-desk>
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com>
 <axKLBbXWC7FjG9Ns@lore-desk>
 <70717fcc-59a5-4029-92d7-42617160c757@riscstar.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Un9wxTbMUDZm+oaY"
Content-Disposition: inline
In-Reply-To: <70717fcc-59a5-4029-92d7-42617160c757@riscstar.com>
X-Proofpoint-ORIG-GUID: WQn7p6-VlVASmrK9tPe3CY8FIZz1goIV
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12c463 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ee_2aqc6AAAA:8 a=84AiC_8bmQjDLoUn-VQA:9 a=CjuIK1q_8ugA:10
 a=DfxHtd_X_eUyKpq_lgoA:9 a=IoWCM6iH3mJn3m4BftBB:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfXwSiBxf8YCjCA
 TK7qisi2s04fAmg5sDDJLAzHQ+ftAYqP1pzjQV4DuiIqGr7yYEbp447zve5/lyzQt8b1n9hNHcU
 5FBaCNKU7/fZsWqUHi/95jz2VXkU4aeRvXwKjhrGK7weLahlMLIJbrvTnOeChKFbnudWQgjTqSq
 2IV8/ph8DRapIUsiSiMirA1ZdYOJOtaSquiiRMXGbPVQknlCQsqKc56uSoTdP8+gSpUiFk2G4TA
 okIE7dnz6/xkWSkEqW/EHM5pdTlF3e8D0AxgVxkPCoV4WCm93K2zXLHV86SLfCcHENN++yBLw6F
 GfI8bZFiVIk9gpzjsa1KLvmSVsz2T5tmro+GCWn82nr5KW2YJDki9iV1rXq4alYHqLJ7VoGx3GF
 1EKMHLkzLDL8vdXpGz/01FG+7PTkaT6YgiHQ97okEa9ggk4YeWDXSxsvzvqL4+0ggHnJ4uBhGpF
 GNAP+RwtfOdSinZ802g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfX/h3SrlA0gBwh
 t5QSFBAgVaxvy2fXOfcKu6bPEkSJpfvgPZHvWdD+Ua9prt4a3vgMnbbVG25GYiiZMrgjmbe3crc
 bQM5psX68yzD/bBYGvzzUC/cM383FA0=
X-Proofpoint-GUID: WQn7p6-VlVASmrK9tPe3CY8FIZz1goIV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040054

--Un9wxTbMUDZm+oaY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 04, Alex Elder wrote:
> On 12/4/26 3:42 AM, Lorenzo Bianconi wrote:
> > > Define a new auxiliary device driver that manages resets implemented
> > > by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
> > > reset device, which will bind to this driver.
> > >=20
> > > The reset controller uses two registers to control a set of 13 resets
> > > that can be asserted or deasserted.  Only a subset of the resets can
> > > currently be managed.
> > >=20
> > > The MMIO region containing the two control registers is mapped by
> > > the clock controller driver, and passed via the auxiliary device's
> > > platform data.
> > >=20
> > > Some common definitions are added to <linux/soc/qcom/tc9563.h> to
> > > specify the interface between the clock and reset drivers.
> > >=20
> > > Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
> > > Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > > Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> > > Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> > > Signed-off-by: Alex Elder <elder@riscstar.com>
> > > ---
> > > v5: - Code related to the I2C and PCIE resets (including code that
> > >        warned if they were used) has been removed.
> > >      - The Kconfig now selects AUXILIARY_BUS
> > >      - Philipp's Reviewed-by tag has been added.
> > >=20
> > >   MAINTAINERS                     |   1 +
> > >   drivers/reset/Kconfig           |   8 ++
> > >   drivers/reset/Makefile          |   1 +
> > >   drivers/reset/reset-tc9564.c    | 165 +++++++++++++++++++++++++++++=
+++
> > >   include/linux/soc/qcom/tc9563.h |   9 ++
> > >   5 files changed, 184 insertions(+)
> > >   create mode 100644 drivers/reset/reset-tc9564.c
> > >=20
>=20
>=20
> . . .
>=20
> > > diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom=
/tc9563.h
> > > index 086f37a40d801..f778ce9ae2e7c 100644
> > > --- a/include/linux/soc/qcom/tc9563.h
> > > +++ b/include/linux/soc/qcom/tc9563.h
> > > @@ -16,4 +16,13 @@
> > >   #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
> > >   #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
> > > +/* Name of the clock driver and the reset auxiliary device it create=
s */
> > > +#define TC9564_CLK_MODNAME	"clk_tc9564"
> > > +#define TC9564_RESET_DEV_NAME	"tc9564-reset"
> > > +
> > > +/* Platform data passed to the TC9564 reset auxiliary driver */
> > > +struct tc9564_aux_data {
> > > +	void __iomem *regs;
> >=20
> > nit: I guess we do not really need it.
>=20
> I'm not sure what you mean here.  The mapped registers pointer
> is required by the auxiliary reset driver, so we need to pass
> it via platform data.
>=20
>=20
> If what you're saying is that we could just pass the pointer
> alone, rather than a structure that *contains* the pointer,
> that is technically true.  (And I think that's what you're
> saying.)
>=20
> The reason I did it this way is that assigning an __iomem
> tagged pointer to a simple void pointer (like the platform
> data) produces a "sparse" warning:
>=20
>   warning: incorrect type in assignment (different address spaces)
>=20
> That happens in the clock driver (when setting the platform
> data) and in the auxiliary reset driver (when getting it
> from the platform data).  I didn't like that, so I enclosed
> it in a structure to avoid the problem.
>=20
> I *would* prefer to just pass the mapped pointer.  But even if
> I try to cast away the warning with (void *) we get a different
> warning from "sparse":
>=20
>   warning: cast removes address space '__iomem' of expression

ack, right. I missed it. Thx :)

Regards,
Lorenzo

>=20
> I think the __iomem tag has value and putting it inside a
> structure preserves it (and avoids these warnings).  So
> that's how I did it.
>=20
> Unless there are other objections I'd like to keep it this way.
>=20
> Thanks.
>=20
> 					-Ales
>=20
>=20
> > Regards,
> > Lorenzo
> >=20
> > > +};
> > > +
> > >   #endif /* __QCOM_TC9563_H */
> > > --=20
> > > 2.53.0
> > >=20
>=20

--Un9wxTbMUDZm+oaY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLEYAAKCRA6cBh0uS2t
rPt/AP9QqdzX83SsiVRhjIpUWQmAuDA7YmkGopiFYh575QU84gD8CeJcWaEViqkI
28xZrgxJhyRdk2x7tMU547Od2OUNYg8=
=jphs
-----END PGP SIGNATURE-----

--Un9wxTbMUDZm+oaY--
