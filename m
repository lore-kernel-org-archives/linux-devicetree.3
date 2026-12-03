Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264305;
	b=Ki4jpBoObOJ+0htwm0UTJcN1W8/vvMMUd9ozcvpl9HXDsu0wIc0eCHikf+Wf2YwKtSXB
	 +n8G29G/Itww5kceTtCQbPAgybaCQ0ufF9gRzC1/5ENKXPS/XK5DtL7AufZuFyZi3wvzL
	 mGiuZKIc2Oo9PPp+V5zjO0bsRDs4dOIYoySKZD7J/VVbMjLpECCW8DsW0uIyMw8rY5MEG
	 Fi0LyP8KDR6WKEnEwWDNL8kVe9sZFLC5zEHqmlnIpfpDNag94/Rbc0R432+yvYquxRbZo
	 GXJVPX0kH0AsHQyuViMd4/nhi/YszSlrEQjJa0jSoghMhctm7CZjlaAebk3Jc3kR88w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
	b=H70g8nyJ01iob+LRZgsRWLYcue0cbCGH8uw7PNFvv1z3xKpUA2XkRSxTtpRjPWl1F38j
	 f8B1MBfotVfhNEc4e4w24dyWMrQW/9hZUhoJG5ecws5fv9slgfJ8fxVdfPLH/65iQG6A0
	 ud98UfKI9shnwgtP3E0KFlkkS1DBL3uH+t68+v/tLk/yimX3XTavq4WVKU1vsJ7jjwKTN
	 /NlC+5yTLXARYQpW7YUfkRHTKh4+JWXb3YLGyzYKadRSjDJ75JFDW7G6W5vWmHwL8yq6S
	 J9SdjYEl+vxazzeusZ1Cfq09gwxTM8EvLCaB0p+8nedR/4xbI6sfkTnhWHCE6vweijg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmRbMaVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNGOVKyZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C99606A33E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C99606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmRbMaVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNGOVKyZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305xC33160901
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 02:18:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=; b=EmRbMaViUEMxeneS
	JTLqybyQCzFjQh+n/br7Q0+Fofsnq1UoDYRr/eulJm+mA4J/4hwgQYhdiKYumPHp
	ZaAsDVqJhEG28or1IKqNJQdjH8dcmmrhaTg33LnETnGLNiY9pIsMu7oRozLTvUdh
	sMJ+evHdk4EVI+AUgFv9ReemUjokgYWPbgxPZTyS6lHo6wcOo8njJigizhh5AwvB
	hjnQpDO0Ap/BA9HGAaqQ78nK3QzT5BuiPciAtNqw3BvPV++cSwdXwPwZdyceOSat
	v+3lc6W2x/R8Q0jGmi8bvoIjZ6AW8/1F8/mgaUcsKcVL0MlH3G/T+F7dJDcTQag4
	s5ENrg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq382r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:18:23 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-677c4ca22c5so21493526d50.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264302; cv=none;
        d=google.com; s=arc-20260327;
        b=MbZ9GJ+gxS9itS4ey6VbF7lQ8I6t1ekDKrFcKM+WVzWQo2U3xu731qpAr0fXFf5C03
         xwfvWRmcp+NIm7jLg2blVSlqDYGUCXI9Yyr58FzNTsKNtA3RLTXEHfGHzbXosF+f4ixk
         Cpfq1DuNm0SQnH/8xObH+GZA/5BXk44GQMIiPLX5al6L9pssOLt1Pjhz0NnKG1zrtt85
         tEg0C7DqBvKYVvgMMbvbtbjSSyGaNGrCuhj2mXOnP7twfJI/MGLR3DZw3s1qzhE+RdDS
         UtC0bI4a4xBEaL1KWaHRQeF7DDOUSQetty2paSW/1CeIXBI29h3vVINDx3MrXFlndCjM
         7Xng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=AZ/LKRObgp1m7b0KwEPQuyseXL8yqYMdwEgL0/rflp3uqXU/UD/4xziKRKUtD/W9bc
         D9YFtCeFPurhNtJTEQZyhv5r4ya0UU2HH6CBxRuMUozuSEfEinBTLZIBgOA2jljj4KX3
         Vt5iZg5qG7PEW6eQ5ONBkbhWdjnGxWVJrWcIfPDKIVf+KTTDO+k5TwZ82r8/iNfZbu9Y
         WFQ0jl+ce4EHTq63V7b6NoYsNqUc5ysnfVzeSndGpGFlEWg+Eg/FwGJjfP6mNBF1/Gav
         vGGm1ecY0k/3dECOjwT6b9xoWzJMIpF9QWNHfw89sM0haf/jp48nUTNOk/szONHdhwuE
         TUog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796264302; x=1796869102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        b=PNGOVKyZAmrZq45ceDNTzzTbhtWg1WJC9Fe/mVxX7EA46JCbC6Dpl2rYnnx8h3KLhh
         wXSWZFdBouZa+DUnNepJ/FSVz9cG1wYpTepxGRQ3UlhdPTgjNeLjSZCe+kNYvNy80FXi
         3Io1vdnRXtxrDGdrnJsWBFhb8Y9ON0oOEDTHd/AfPu7xbhGC0BaY30135yKwRweSu7H3
         H2tbhZXAokAzyD+qhY8R/KvDRLjMg2nPZtz62Zlq1Tpiyhuz2pu4IGc8Uiu76PQ/UxVR
         HicECbZjB0vdycfAVWU0fF0lWDQRPXaYa9UIw3npMO3Gloejgkggz/eHuSX+om16j1pS
         bjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264302; x=1796869102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        b=1JV/etq+7kYs1E+D3X9a4Yokhn2iiVyay9fUU/O8qrf6lff3Y8f+VKkzbkvQpmRdrt
         Il7W2i88zY1e9CqcWew8Q81rfWqI0GJnK9l30z2cGG1y9Q1ZlroiAifGc3pvUyHrXPdh
         EiHcpiLj+dhcZvafOl+6n5DzWQwpEPiVa4kCW98sQQqvQ2XLBcNbH1EzQ3oZRnXi2zuM
         J3m4ZmpLu7QNNjtE3ykUDw6IMYfMIzs5btfUmJi8j5HC3srBtlfd3mM+2MNMQvYZWVHS
         xww7sMv63PKn+sIJBRA0IvVSgiordccDfiU+Z8QfXMOFDodqSRbQs9IiGvurHitseul4
         vYGA==
X-Gm-Message-State: APuU4Z8bQRGviMxuXXmVlNlVeicVpJ8gZfKF9KSO5B8qbQkpuLueh5NT
	iaCHqg71tCmzuuy3qTpWkNum4CCZ/4gri7fmccrMCEdRiLfx59jUY4ow5RyeExzGSalkNUMO77W
	SorDttvsYDG8jQJQPKiRDUW8eVcPxjy5CaDi8RhBAZkDTgVNo2Enk+7x6aijeDIpg1ozTF7z8ul
	tvk8WmEg3xIhAwqg4sw+cWYHkifHvzI5EH0zq6dwE=
X-Gm-Gg: AZFdTZc02dyMQOESN8B3G7/7QoZ1kkfBiUyrnAuhvRHh5zfFi49g8SO2Qi54g2H0LTK
	aFhQNOoZwFrkoHorgbqPSzNJK/a3aCHeFCIh9NDk4iZeNbE6DfsqyH0l4NU3XQoeOptoGgyJfEd
	bbkP4e/hYd8XU2UY8mozhTp3k4tPyzTjVE+8fKFEDF48nX70dO4srABp+hJA==
X-Received: by 2002:a05:690e:4890:20b0:679:a252:70e7 with SMTP id 956f58d0204a3-67df43d4e54mr13506510d50.22.1796264302051;
        Wed, 02 Dec 2026 18:18:22 -0800 (PST)
X-Received: by 2002:a05:690e:4890:20b0:679:a252:70e7 with SMTP id
 956f58d0204a3-67df43d4e54mr13506501d50.22.1796264301352; Wed, 02 Dec 2026
 18:18:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <20261202-nvmem-byte-mask-for-split-macaddr-v4-1-039f1b0afeca@oss.qualcomm.com>
 <sashiko-outbox-245630@kernel.org>
In-Reply-To: <sashiko-outbox-245630@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:18:10 +0800
X-Gm-Features: Aa3M54rIKWnC-rq63kuezmXPRxlYEbcfkMfPVe5pSKKmw78HTC6qa8WgIQ_IRjs
Message-ID: <CAPTcHHTCZCmbYGSPF22gLv3L-gSXoHFud89onOxhqEjAU8d9ZQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: nvmem: add byte-mask property for
 non-contiguous byte selection
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10d16f cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=_-Mov2zjDeuLEv4YjlgA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX+aL8ewua/oOO
 khhWs2O649mj2gjrgbsRCTlCBna1Fnsza8U//lgE549EyanKHvQ+r0677ZT82oV1j6XXtfPcbhO
 nyjLrfpcmKlI7c2Q/NvChddnDhsXYbM=
X-Proofpoint-ORIG-GUID: ZrMVMe-J1LVTqrNm-7wmXzDJSJkbd1XO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX9kza7V9mq5GW
 I5nTeaxQFZekLmxk8qRg+0F8+LDQ1Mek8VgUNF2Lp55Prvhn6wnnyUBGFiCRK6Ga/l30JP11tyY
 0GFOvaftGcXrk+JhLR4Nyyev5eDti6pvO9h+CTlT4RB+l1/XjRGDIQm5a4n5xHbWJsA09ASx9b8
 py2vMJgFLHv1ZNCRU1B55ATjVBhs2tYt/ZqmK0PHqSfn1t7jwrp0UdiPAUkNQy3w78XFaw5+sct
 Ry5f4FSuQVjlsC/VN2kZMICV8clvWgNDcTFU7aGU4sludap7M9nXM/eEfA0BMALeAmxSIJSLIl4
 KWeI/vebsMfi5SpkL24bjEuC5ZMn7TFf7lds0jJGgpg2nEDwt4PqPH881mcLSCYjpw3UJl6n8at
 CtuEtd67QUPkla5P/Lu7psoKhrrKLz+zoyKawXMWvQeexXnNFlS/Vw2wR9auXb9fLYuIxb005aC
 jZJQ4wRcX6LvPioY/Uw==
X-Proofpoint-GUID: ZrMVMe-J1LVTqrNm-7wmXzDJSJkbd1XO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030008

On Wed, Dec 2, 2026 at 7:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: byte-mask redefines reg size and reads
>   beyond reg
> - [Medium] dt-bindings: nvmem: byte-mask added to fixed-cell against
>   maintainer direction
> - [Low] dt-bindings: nvmem: unrelated qcom,nord-qfprom addition in
>   qcom,qfprom.yaml
> --
>
> commit 4a212237811eb974de49d8b89d27971b7e08603b
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: add byte-mask property for non-contiguous byte select=
ion
>
> This commit adds the byte-mask property to the fixed-cell NVMEM layout
> binding to support selecting non-contiguous physical bytes for a cell,
> and adds the qcom,nord-qfprom compatible string to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell=
.yaml b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > index 38e3ad50ff4fb..46e1101ee98ae 100644
> > --- a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > @@ -34,6 +34,20 @@ properties:
> >          description:
> >            Size in bit within the address range specified by reg.
> >
> > +  byte-mask:
> > +    $ref: /schemas/types.yaml#/definitions/uint32
> > +    minimum: 1
> > +    description: >
> > +      Bitmask selecting which physical bytes within the NVMEM device r=
egion
> > +      contribute to this cell's output. Bit N set means physical byte =
N
> > +      relative to the cell's base offset is included; selected bytes a=
re
> > +      packed into the output buffer in ascending byte order. Byte posi=
tions
> > +      are relative to the cell's base offset and limited to a 32-byte =
window.
> > +      The highest set bit must not reference a byte beyond the device =
size.
> > +      The number of set bits must not exceed the cell's logical size g=
iven by
> > +      reg. Cannot be used together with bits. Cells using byte-mask ar=
e
> > +      read-only; write operations are not supported.
> > +
>
> [Severity: Medium]
> Does byte-mask redefine reg from the cell's physical address range to its
> logical output size?
>
No, the reg defines the output size only, the read size is defined by
nvmem parent device, this is guranteed in the code.

> In Devicetree bindings and in fixed-cell.yaml (where bits selects a sub-r=
ange
> "within the address range specified by reg"), reg =3D <offset size> descr=
ibes
> the physical address span occupied in the parent NVMEM device.  For any
> non-contiguous selection of K bytes, the highest set bit spans at least K=
 + 1
> physical bytes.
>
> If a DT author sets the reg size to the logical size K, physical reads ex=
tend
> beyond the declared [offset, offset + K) reg range and hide physical addr=
ess
> overlaps between sibling cells.  If the author instead sets the reg size =
to
> the full physical span M > K, this description leaves the contents of the
> trailing M - K output bytes unspecified, and consumers expecting an exact
> K-byte cell (such as a 6-byte MAC address) receive an M-byte buffer.
>
> >  allOf:
> >    - if:
> >        properties:
> > @@ -48,6 +62,13 @@ allOf:
> >            const: 1
> >        required:
> >          - "#nvmem-cell-cells"
> > +  - if:
> > +      required: [ byte-mask ]
> > +    then:
> > +      properties:
> > +        bits: false
> > +      description:
> > +        byte-mask and bits are mutually exclusive.
> >
> >  required:
> >    - reg
>
> [Severity: Medium]
> As reported by Srinivas Kandagatla on v3 [1], should non-contiguous byte
> selection be handled by an NVMEM layout driver rather than adding a
> byte-mask property to fixed-cell.yaml?
>
Yes, will move it out of nvmem/core, and implement it as a nvmem layout drv=
ier.

> The NVMEM layout infrastructure already supports custom multi-byte cell
> extraction and post-processing callbacks without extending the generic
> fixed-cell binding ABI.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b=
/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > index 566304ed4c786..d7f48d4ed1ba7 100644
> > --- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > @@ -42,6 +42,7 @@ properties:
> >            - qcom,msm8976-qfprom
> >            - qcom,msm8996-qfprom
> >            - qcom,msm8998-qfprom
> > +          - qcom,nord-qfprom
> >            - qcom,qcm2290-qfprom
> >            - qcom,qcs404-qfprom
> >            - qcom,qcs615-qfprom
>
> [Severity: Low]
> Should the addition of qcom,nord-qfprom to qcom,qfprom.yaml be split into=
 a
> separate patch?  It is unrelated to the generic fixed-cell byte-mask prop=
erty
> and is not mentioned in the commit message.
>
Can mention it in commit message, but I think no need to split into a
separate patch


pw-bot: cr

Best Regards,
Hongmei Xu
