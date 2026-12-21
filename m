Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835514;
	b=MIqApqyrkaXdk5cfj5BcM7YEk/Omsk9XS2OwfNLI6PZc8914gg+vOfmeBzhQYmm2UZgO
	 LiArkJKcQgBYX8FmgC124NwjYf9h+lnpo5tSbvOIzm85Oz2UYmZ+y+hEHDVFauKVP0wz9
	 Zo/Ulezy7SX2I/eyXvB6SrT7Uq6ggkIoPhUHe7XLg1PuAXGHV5ZG2AhYRDH5wdKnwYkms
	 A/gqlw94g0RAKZWpcutaTL5P7lHgrMlihBRkfgZ7kkgO7xSFpGAJnfE56R6MPsSSDqUhx
	 DGeZL8l3wUID6cED+sVdwFOTH9Y0sWT92Lf9AixAsJ0LB2VkEr5kmz/ohzaHqc3I1RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
	b=S068YcnkCgJcuZTGeS5Jz8dmucbDqbVdM9IkKsbviUzuKBoIRmBuGmtfubEo+N9ksBYH
	 9rhTyLVNnOvzWMaR+o80+2BlLyAV8JoNpOLfjjB4sjmzRy0hWoiUNzpeTlUfREjA2fMyA
	 Otqes1e5XG7vJtJDJDooqp8MFg77XkXinVOjGIs7Jtcnl8We1Wzh3H1nCeCpKBaioXgTY
	 Wy+Dy8C9E4NOmrVzCE/jfwbiR0tr1E6RUTqiTUVMpX/k7/6SUNHHdLofSv9CPoXyMfrsl
	 BoLH44IT5iATTc50YazsY02Q7k+4L+w9jmYJhiMT7j8XK3hom81ItUu8nFU3MOzcPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gy3xjYfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D5A606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gy3xjYfR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6dHR11685419
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yQvHEzUIq3F/7a3QE8eRq8ZF
	K51VI2psjtC6imdLld4=; b=HS2XdzG8M2MBt/DK+94x/BpsuSDSy0A6nuYyK67s
	FmpQXhJQ/9XI+xb6CqNTjdaIMBdOK4MrztthmP39ADTyTwNu4m2NOUCblMQNCN4T
	fL49r4hhZBmvRpIxocid6OHcW39tn/pbsZ16rxniEueoF858ZNUaXwYRsMR8raS1
	Wn1AG/VM4hWEuNqmGmTuJMAbHjryS2vBCVHtFeahJPohvDYWLUa9UnWnG/buEo1p
	7EKo1pknyGR9p4wDGSbIQAXi8Szs6FoEXF9hzK4HIw7w0FVgNUepgWxgVKJ1nuoS
	PYro/UaMqu9ptKQKUN4v0axP8fuZff1O11ii6eo0W1eA+Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j80gv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aad61c18cso4823975eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835512; x=1798440312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=gy3xjYfRQmqu08p8/LmV4b45Dc88fRXNs6fV+mDIfJ7JHA93KRrN5Qj+seN6sifQlr
         AFdUaraSs0VWdGViV6rY3dAALFkY6ynGBI+g2QbqLNrDWAFps1hqr1OaCuzRu3gn7bWs
         Gxo9QYqRDG6eOfizDigg9wSZqlk7IQ0Q68WqCNXGT+/aJagWqMBbDtMzlSmUhLv0nXh+
         gw9r1TsXvpgyhH1WSlBuSqSiy1skrx3ITxEU0NdIm3z4rtjOaKFJfIHqY/BltdmBdXCM
         QfX9h0Q6zYjrF4qHj0t2NWeuhLHKSPn2rGw7Vi/IQvTgvhmSXpGPxftwlGTU4LcATJtW
         46nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835513; x=1798440313;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=D/IFbcxPHOEcdS4MLKBMnRbmzsUx/M6tXoZXVZQO4TlJb0KaYshgIf4uglyoDWv0qA
         6H6HLlDaw4JTwoDk+DD2LEaVd84H0vFm8uuQOtyF6rroqSRuG2tEP9TRr01f1njICW6k
         Q44WB8k/dDEjZQvm4EL8Wdzwd0zhXr7Xz3uq7E+86URQdbJMZsEZBhcH+I0ooQAe8Xul
         28//xyxmFC/49CPR4zAZnECv4t9T6kRMZuqRwzeWPAIK0jFbXPuuyQEMlMHAy7SR6rAG
         jeNQ7riO84zHHw5tJ+boI7o/xLi60LO7yeNjIl51fuAr3NDdPKQ2w4EW8AvydZxl0Noj
         lvpg==
X-Forwarded-Encrypted: i=1; AL+hErFCgUB3E1Hj3Qwh7RU6rK/KVDjPeXPkAzxrW1PKMQqpZl8FeKy/rgkTlDR04Onfn0A/zlJOUDEgcLsZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH/SxexDlEJawMrJdfH/n6TovsuJe+vPz0CXgjWOYWA+1gwUJPD
	3TrMUy3EFpSGRJHiQWF4YXQb2IQkKyTAGoWwLa58E52R+FGL7bX3+/MperlVIn1Lo+y9s1CdV4c
	M1O63TPUqqDhh6LRUWrCCXduLG+Lq4Lkc0QnXpdbD4sANF9J/rxmcERpsi9rIGmlO
X-Gm-Gg: AZFdTZf3ySIbqrMLqhBewk6orFiwE4RRhAvEEwGVEieXNQgnFpAEw+DOuVEGQJewFol
	h2dGZP0fEZP8TFuyBSxrLt1KFmFCVfGDkUFQtVegpMtH/lJSPQyjCueh2bKBwq6GTOcbQjoOd1O
	smC+MbeXESF9z2j+pnLHLY7fajC07Fy+xVpBYpm5w64QuWgVlZQofwKRaUyrlrgd7aiTdBke8SC
	xDHnrmOmw2sKeSNKk+03VDKwwPMja8XSRsIVsJFmn8uCmj2spBBSIRAay7VetTuyVzN+/UD4sOy
	v2CLVnfO+UluSsD+4tpnN9xJeKctoMJmyEDUpTrKjNDjtDP7AV3o7ZWKq7chZm3nuVgyY1nWlv6
	f5fWR4TmYMKYAQs1kZw++/tQCwSicJdgEKf12I7aRVYCPSqAhaUIsIWJsbP21L03HwAg8h4N1hU
	XvvGpYHWeFbvq7vQhEpDN38R6IDLN9ZyOiPeR8ta6/oTG/Rl+zJhJruKMI/K5Xw4UbHBt6nRHUk
	uBnr9hit9SKdoXPqA==
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671183eec.12.1797835512601;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671137eec.12.1797835512049;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm22056449eec.29.2026.12.20.22.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:11 -0800 (PST)
Date: Mon, 21 Dec 2026 12:15:03 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
Message-ID: <ayjK76ZtMwgucFu0@hu-varada-blr.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
 <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
 <20261220-curvy-meek-oriole-bcc63a@quoll>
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
In-Reply-To: <20261220-curvy-meek-oriole-bcc63a@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX4fOmiig45nJ1
 f8ttfqQ+ai9YTEV86A0qw6c9jtfvWokELdlb0nt9HxgyhUis9fG/8Kys5MMCGOpq37uWZGRS0NA
 yb79+AWxn6+sIqhNBD1EjQYRVRrM+30=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX0xHbJidfoB8e
 vB6dGbmAcYmY3kUA3CoRkLBJVDAL6x4aWeaZqq127NbHCze5JJ8EOnZL56ow2X9HedqxNYDNfwH
 jIiw4PMyy1lyHJiZs1jNpSIgf1Ihp19p2p1p8wikvtWzRL5co+QAnKPsBCKyuyHzrwcyqn2svRT
 Cr3CTFXIodQQqFLXhK/CIHzi8fjON6pPoYMaZDR8PGEURWiPLA22MPZWUmKlj1GqWWglbNtAAcH
 9HjhU+D0Tj3vB4frRLiH1pO9PAzkcXkTl4fZt6FLaKofe1cW5fbSFdY91Mooq1mBeGF9+nthTUZ
 U5IYpIs+VkfC0u03Ebia+n6gy46iKn9r+Jm+WPt63Ne1QccLcvVhRfIpqGXKftqPOcndFRBRE/C
 74E2SagqQAQiMGyMuveHUyy3a9AVcCXfjX4qBnoaW8SXMdNIVGJDZ/j8LhdIy8KAZKzwn+hhJ9N
 LJkTAD7dUjSXBcOiwgg==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28caf9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-MnNO0j6CHifb_yWe8A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: sRoWRs-7ISWYbBAW6lTN78C4g3rHZ7ot
X-Proofpoint-GUID: sRoWRs-7ISWYbBAW6lTN78C4g3rHZ7ot
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

On Sun, Dec 20, 2026 at 07:56:43PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 09:46:33AM +0530, Varadarajan Narayanan wrote:
> > Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
> > interfaces. This will be used by the gcc-ipq5210 driver
> > for providing interconnect services using the icc-clk framework.
> >
> > Acked-by: Georgi Djakov <djakov@kernel.org>
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
>
> <form letter>
> This is a friendly reminder during the review process.
>
> It looks like you received a tag and forgot to add it.

Apologies. Will post a new revision with the tags.

Thanks
Varada
