Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729478;
	b=YV+zu9BTQAGTvJrbREXg+EzThBoVrNtYEByrFz6Eru6ANRWtEoOa0Kr0wja6ravyojpC
	 LsI0yMdCzzWSf5qC0XTjk13lAqHW/KtDTdtGXrVuyDldugfvQVcEhQweiECeUAjHH1Bhl
	 2Dtm98X7T0udvozXdl6OvGuZQ0lYBJWPpKadXgIVyPDYptJMkSXtvvYDxkaiOV6yf+izW
	 JSFra41JFR7oqBDc3W6ioBNOgPOO/NKrd7LCWEWzkzYWY9/DqhVXNFfmDsG9dQ23GBjHq
	 gHqulHFiTLrK7Mzm1AD8bGH8/PAT5pTN5TJQP2W+sMtZErEa+L6PvZla8Eqq23Trg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
	b=vyNFaV5UJmMpQiNBqxHoN2vpuMzWwfwz4KuYZVVoQw/y1Cm2PQsMm3X/kPbkkHT5t56Z
	 X5VtW5C1cL176fKgF3+FLfq4viP7xCHVToBKSILS9VCQHZ22UK8I+vtedpqN+XCXPLgXk
	 0bi/7Xx6MxjQqTXrSqJqPzGEkiO5dysfvo1YQ9W+UheBiRCEsR0jZ48On9RtzVDfJCcdC
	 7VMQ+/uL1oVbjNEWReej68FD/gcZEvdE7BlKfNm8tXFkrRfBhOqMDZ6pTvBlZlnQMOpgq
	 rFeI2PDrIp8FcMBL24tEZX4IabTZKqb+vkEGz01iXp8fYfeS5jqGQpjGEu7fa+Ix2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC134ryN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1RRQiPd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC3A606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC134ryN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1RRQiPd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQJiZ2502648
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fUhMBrQVlCE80E/llBab0+4G
	xajOyDeSNGPSXtuTDUA=; b=WC134ryN8d0YfGALzdLZ2dQdNRsbNzRm1oHIkKYS
	uXBkwXptWJ0XUBi7siHeFy4Fq5LXHKnMH36A7Ji0apq2aRH46P1HFtegz6a2aaTU
	FgmSlh6dIa0nRN1PmSm/JdC/ZWT2cPUIEdnGCRhTdd6zkqNdmTPp4iHUO20xSWEu
	L9L5w5vJBBJkKutRRhjR1UNWPjqnUG2ZnqPAKYKDfkJWxBbPhhexGmQ4neV6rXq1
	CIBQmMEEZFkiTnD5oDIo2ayUWzFEh7CEbRt4btlSRG+ImV751qWJe9f9/6YFKybK
	4AIaEdeUz+BsJ6xKSiRjmqKn2XpP1wDQSTQjVBPI6Ud0YA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gmmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:31:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so548489b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729476; x=1797334276; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=R1RRQiPdeSJH58RHAQQ5zp4eKhaLVbmAvDxsw+jBcYsL2PWbUlRCCJ2AXcyAK94GX4
         iIO+h5T6xrYx9S7XfokBAQREf1+Ez9QN8CChoMjNjtjpgjsxOV3DAG/OzwEXCX/t3stE
         +cwbc6zboSGnwqAGjca/PdcIJ66bT3uRrCo2cI42YfBtXByUzeDzFyYZHqc2TwtVIUjg
         +Enu97DQM3HUz0by+RqF68Ktw1bvXCcLGlZ7CvAaEeZhJABvCW7skSmOVM365QyYt0tP
         JOggz4y6l7X19QNXHTvDyMkIWa2ZxME1M5J7R01fImfYn4nwqqHJ7LddGqhMYIDB5RFc
         xTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729476; x=1797334276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=VwcztQosAiIyudwADKtcUaGyd0y9xvJvuyjGPZpSaCVYJtpmtwxR5S3Vb8vD61AVun
         S+JGOmYjulVJhVMgR6L0c1krL+pgac+69r5BIXXUzuMeRfBkfycKt1AJnEw0arVX6kzp
         WViQObAF8z3OW58koWajEb/rgMhuxnwcvF7ZF2ByZk1dw+GFNbKMuj6a3yrJBxBnoNJS
         NtwKYDtVxVJpVN4t7F56O5M9HCVuMDTs0bKwqQgJxssr+y2f3N/QTXjG2/KmMIOLQmZV
         qlE4LcOdOE5Cyp3U85P9MVIRYB2FJUPO81wAJIJdwpJHef2xeNOZJfRhPILiuuah5jNA
         jNnA==
X-Forwarded-Encrypted: i=1; AL+hErHna3rESRkY2uFKCRNzmXjKeVNyP4oQZJ+lCZ2eYG+KbF6ZZwBvF2GLjQxmgjCU98jbqw0AGZo9p2vZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/MUP6rzhrgIJtAcHSdyrkerwpLgyjfONGJsrvdQfg97mBOEvSf
	f2S7HCN+Re1IOwEASxy2tXbooUdZKd25EU1SFAAL57LK50uDjPbMg6ukHQ7DbkfFUDXWu+5arE4
	vUIilprNBqW0Y/9zs4SY8qno2jsUoWbl47nq8pQtuACR33r7xBxvvQtgcoBxTCBlC3oPxCndr
X-Gm-Gg: AZFdTZeQ7rKA4gAF6evbGEQdg8xMf52hDQTaI4pvDTocXx75KQvORIpqJyuRE5/o/JU
	a43qKjM9x0bq7KPhYnFYDs1GTrom0B0cE8YWroVR+WybKVZ/eDM2CwuxLSoFDUtTMmHDJRzdC0Q
	BuplFFti81e3r62i9DAgpSRM/FA+YX1xA3WajlGik8105BPbWm684wfqlvAP6LC0bBl3fyXh6ZA
	IjEjkSwE+zmsVRPZMsjyAF11Sfr3a8fnFolht+9taGXo0jC6zdScEb4P+Nm4oHMSw8CGqK8wCTJ
	+qu0YuIMFcbn0Cc+8MRWN4PnXsCW3iRQw/vv6YnnIAuammpVTT872183p7YbqdyqiF0Vm28JYnP
	SoJEwzbJgOA+25Jc/2MBsPd82Z4R9j9s0cB7aX10N9Wa0Nl29Vv1WzO1Zcjp5Bg==
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385469b3a.38.1796729476330;
        Tue, 08 Dec 2026 03:31:16 -0800 (PST)
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385440b3a.38.1796729475759;
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm7853259b3a.12.2026.12.08.03.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Date: Tue, 8 Dec 2026 17:01:09 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axfqfYcuaxScu03B@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
 <axKfBUNeA1T75DLT@lore-desk>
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
In-Reply-To: <axKfBUNeA1T75DLT@lore-desk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX758yh2Uki54d
 q24CXQuLl0CpnzWdpq4TKbGgTM1K0ufQ5kDXviiDnMuXkPsT7DYjL6CU3TN+Hhx3jhlcXyL0yl4
 SwJ2Y0YmwRYLT3ARCJ39Y1fUjKvxax0=
X-Proofpoint-ORIG-GUID: vtNNyTgfd8hs9fQ3qsaiOa1rtHNo1cgj
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17ea85 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=x6BpqCA7R181T9yhIvAA:9 a=CjuIK1q_8ugA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: vtNNyTgfd8hs9fQ3qsaiOa1rtHNo1cgj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX4nCGnGF835pl
 T4ABGbh1mjQcRFfXEKX5h/G7gyJZh0T5DixJlpzY3WUynwun9VtA9MIiyISvWmnhJCTXpWQvV1s
 bB3rqhJsefbUHxlL31QblXfZxZm9fmx1gtq+UBw8b1nDh4IwGsrXs0CMemtO8mJseVGHlphamsA
 TVcPO2siOklF31GIFfmXYYLqmpWujAoEeVLAaaRDceRcIUbv7AuguVltnwxkaRF5gMZliVhGJMf
 fnzTk2U0ECgZpJjpvchUaB+z0ljjkztP0vUw0MJWwIAyroYdP/VJQxC+AJi90yXvH9UsCEDGctf
 2SUzfCGJ86CUuGVIxJolO38qrSDw+ldTPB5T+vh5KJQlHIEk3R0EywRPZPGfU69U7L0f6DrfRqS
 ZzjK05hOdl8fw4SaTzd/ooSJDrnJiIq3D9UPIn07870r5q8bpeckViaPEEdopXpp+VRAmlxCzNc
 rT61mGSExCB9654H64Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

On Fri, Dec 04, 2026 at 12:07:49PM +0100, Lorenzo Bianconi wrote:
> >  
> > +static int
> > +qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
> > +				 int submode, void (**init)(struct regmap *regmap))
> > +{
> > +	switch (submode) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		*init = match_data->init_1g;
> > +		break;
> > +	case PHY_INTERFACE_MODE_2500BASEX:
> > +		/* 3.125 Gbaud */
> > +		*init = match_data->init_2p5g;
> > +		break;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +
> > +	return *init ? 0 : -EINVAL;
> 
> I guess you can run the function here instead of returning it, right?
> 

You are probably right. I was trying to have a generic function that
would work for both the validate and init functions, but this is
probably too complicated. More details below.

> > @@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
> >  					 int submode,
> >  					 union phy_configure_opts *opts)
> >  {
> > +	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
> > +	void (*init)(struct regmap *regmap);
> > +
> >  	if (mode != PHY_MODE_ETHERNET)
> >  		return -EINVAL;
> >  
> > -	if (submode == PHY_INTERFACE_MODE_SGMII ||
> > -	    submode == PHY_INTERFACE_MODE_1000BASEX ||
> > -	    submode == PHY_INTERFACE_MODE_2500BASEX)
> > -		return 0;
> > -
> > -	return -EINVAL;
> > +	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &init);
> 
> Why is it needed here? It seems you are not using the init function pointer,
> right?
> 

The validate function just needs to return 0 if a matching init callback
is registered for the particular submode. Should I just have a switch
statement here to check if the matching init callback exists, and return
0? In that way qcom_dwmac_sgmii_phy_select_init can just run the matched
function at the end instead of returning a function pointer.

	Ayaan
