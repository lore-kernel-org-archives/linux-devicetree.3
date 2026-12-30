Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607279;
	b=iR30ZMRx5vj1kg5DlirRu/4FXo3TvKGmFmViSTV1noGPQvECSDFUZFcLOe6hQ4hqzVjL
	 TXWGLiEyNVNSWIx7I+rjZdffivXvLOqpcB9ikLCw0QueR/Ao4Y2ndxGa6DPN7+wvNg8qm
	 /PLLNyQHuEBy/9w3JlwXge49eObjW1en1EW2noLOpk25ceS3ZpYMi70ExwDoK3QevBA7r
	 iiNDnjn9qqrNKfN/yPXU+mx9yqhbGnrS7TMXLUD1vN2ZVn+/p8ULKeTvA7yl3vTe9IyiL
	 BVm9hZ2T5xEG/j1VqYM5qDS+SZTjVBmdMrEfF5Jp8UZGlmK+Y3/M9OALx3+RKZDujNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
	b=x4J1Uz9Uku+W/ta/+fVBNXgsUXNe79YkRDfawpSB6dEcW/7hZIIdDpkB9x0ufhTuC2cQ
	 Ht1oLQdkTIiivDlIA5DVvBTc6OTZYkqDEaIs+5i2l9BAplEb2lfggmK+pUwQe/4/Ye9We
	 F0BgZhbDYk264aIr9XZgIZc0bZqjN55HHA/HN4AVcrDQ1gyhwm0nP9TNVbDCyHbD0NU5F
	 YAQAwQQ5UjKbn01SZmS7La2ZUfWaqbAubx2ilORTgfdI3LzWgi0mLUcr+xlbr6Iy94sBq
	 +zbtFKF8bJlgAAy192G+j2+W7JVmpv4N8QWyRWjwuomlhnigkTqg+NrPuJ+KtyNZOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFo6w6qB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86093606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86093606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFo6w6qB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNc0Qk3609612
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lkj2NFcI+gKJ0gOyU2HJ5/g1
	yOojTtIIwJIVovPcyu8=; b=h3sjaI1Nw2gOGmc2rME5E40g/ioFpLZnNvIf8WFH
	pN+GMAGL/z7nQKgGPobQl7VxJ0lSWOTv1RWksxjm4rs2y0fYInhyZR1M8icVQOgw
	HqiymPhiMtnnPnMNhCq/EPH90Efnfs1T3S3g6+MDt2Bl7bzh+t+b6GmxkQGbVEbk
	KXVQrpu/5gDqtk3bMyQpPkXejBSxdMxujrY1aqp0R1SuFv1Cy2c7Y44hzzvsJEAe
	SdULVN1TPGw8E/2Npu1+DgWZkFj77A4tIHVEr4np/vXLVQjQIFeQurnyjwYUIpxK
	UPNzkPmAKuTdoM/+0RL9uMvVjuw1IuWHPoumXGcIXAVLpg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9en3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:07:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so7003430a91.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 21:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798607278; x=1799212078; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=PFo6w6qB6mIkAkWt2nutZub7k1co92Xhk256YiqV8WAGjQhQFRZ8uKEl12KBSO3ZWb
         D30T/V9b0fUcEIM2IRvGnfUW9B5vvw19GoVenX3dhfqbWODEvNNi6N2UZbbo79dkHONq
         dLuoz48RPp7Xbw0n2wDLGg9LZFsyJo4MUCEViT8qLryl+BYQHBet5SM0haq4qSGbiXma
         fkHNlA4pdgBQf7SRStJSxAGAPlRUp7iMxQB2dGVrzOCqPRruS1+OFJ1OwK0zaneuolXt
         rvArNg+Gql0ngOtIqILqtbsLt57okd4/SjhVluKaxBCKF0wP3RWEokimOhGldsq4p123
         pqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607278; x=1799212078;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=jz9iePswGCDGt7sRRbIwkaInMVsBaLIbxml5CCFE9qyAQXcRew4MUho5C9tPcMOq+q
         3A5PSffj3XdDm6CFq3L/1TJatL7+HYa/HVqsIBQHlD5JHZwYyTj4fS1txyIIGN6KmjRl
         K9vjHEqhM5D5PY45ptvN1sw4ixCJFhzQmSo++Stbud1Y3GZu476AveedIwQ7QMhFFXXS
         SBxgPQWo+Bgr2qD4gTFRqMzZjUV0c0sj2uMmwjICWTEGafg1BUH7Pp3jEy/bn6SKWOHO
         4PF6lkA0cRwK0WL3+wvLMC/XLK2AJ3rDM3tv2jPSNy2EOGqCdHkkyD/W2/sRouf8wMGT
         dN9Q==
X-Forwarded-Encrypted: i=1; AL+hErEUein0wgHYpmOf3rJZqMVCc6XOBycMdylMUbUC8cV6DNE/bevERjZPgPxltCEkPuQ9L8hYfrSM0wis@vger.kernel.org
X-Gm-Message-State: AB4q+uGCXoaV2dtgMiVj33/kKBrTnuPvxnuikg90lYHdmFGOgnZ+y918
	FglxNXNs0Elt3FQ7c52ZU7vdd/s5rGSV2tJ3CDM1TGnbRRVI7PVb7JPoAHbfHVNqvBUOHjvdj2Z
	4kPILI/PmqUUvO72Mb1x0aWhUihw3vpWmVDZ8NddGYZge3qLYnb9wUDDZbBJPykhRqWwNAYkK
X-Gm-Gg: AZFdTZfOQctqK5xLQa/JUsUXIXYeqO5xt255dJOJVEqiYpr8lfElbieShTOwzXRsdDw
	ZsqvzO1pTVpn72fxkVDDun6l3H8yg+reyfHX0AIbSWBiZY2PYVhHVNhgdJd1FQH9+c/pzuX+97G
	lDfvW80VQWAgK12FYTABgP/J7lq/9E0tKJzORSE415kBGvd8UZNdQjNc5uqRpQ9RjsfRtdH8ePG
	NNgDe7450QHn43ea6QusGbAVa1nQ6J/RZHfQmG/efApIvVPtA62xLcDN0AlLQXwf419laWh51gb
	XYHmTDXU/13E+MqEMmLK2ztYUFH6HZ+yXDaWZoeIIXToIvnQ5ZRo8HkPr/tHJ7I5nzTjJtNqhXQ
	h6y26RRD1mFY7mG8QTS/ELbS4Uy40hdTAmyvqUn48FerN5pfRT9yU7EW2Dis5TWc3rV6x/oqmwp
	aHd92xEJWHNw==
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854250a91.45.1798607277896;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854227a91.45.1798607277404;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm50336573a91.15.2026.12.29.21.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:07:56 -0800 (PST)
Date: Wed, 30 Dec 2026 10:37:49 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
Message-ID: <azSRpe+DbEttSjn3@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
 <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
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
In-Reply-To: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfXz5tq7EjN6mLL
 m3p3NY5eRqfXHG4OtQhsyfF1OVQzXoS35b6xOxXUSYbtXDHlmIKiij0d0K+wthQy5hxvHKW42G9
 kK2lHuFyS2nR0KvTIZCe9PBWjciDyuM=
X-Proofpoint-ORIG-GUID: dT4DfD0IEP5JWGFTYTLp7fPgWE_cV8M3
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b3491ae cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=vWTuYemc84Dh6Lj4M_AA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX3vchCntDGVe6
 aITwu+QPv/JhLofTUT+V6cvSlVdIj0qyhtUjaRfG7JJ2I0ZcodHy8T8GXhResunZEOgdZMY4kKU
 czmLiqHnQKISFsS1dQ6pXrd609/xtmTPZt7pkIH4Ra7Mm54QOQawvq4Em2JVtQd3LwCCfmAHk3h
 iMNvv4EU1ngUEXHXGPMT6zv0qb4c2K6PIyW9HTL/A+E89NvJpDKXeGn2S7HlbR8opsPBlhs6qrz
 M9zV97mOCGZO0Uob/HQwm+V0HRMSP0vMtypSAXJCOPY4Wgku5Qml82XCGhkLLSWcKHbplOPpjuU
 E1cfpIfPAnaRM29at4EcbgpFDKPUX4qwusmUnokMM2RlOZG8IKVnMlMz846KW2F5K8mRNnVuhwz
 jM3BaNdL7xi3wWLb/hl3qpp4PCs9AuSNUROORq0miMjQRTXJDGNC5P+EZaKiwUgR8lCjUx2fWNC
 3+3evyDWwmQVsx+paMw==
X-Proofpoint-GUID: dT4DfD0IEP5JWGFTYTLp7fPgWE_cV8M3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300020

On Wed, Dec 09, 2026 at 05:30:02PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> > While both use the same SPMI bus and driver model, they differ in register
> > layout, status reporting, recharge mode and JEITA configuration. Extend
> > qcom_smbx to handle these differences so PM4125 can use the existing
> > charger driver. Select register bases and handling based on chip->type,
> > allowing SMB2 and SMBLite to share one driver and power-supply class
> > device.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> 
> This tag chain is invalid - are you missing a co-developed-by
> (signifying pair programming)?
> 
> Your (sender's) s-o-b should additionally be last in the chain
>

ACK. I will add co-developed-by and correct s-o-b order in v3.

> [...]
> 
> 
> > +/* PMIC IP types */
> > +enum smb_type {
> > +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> > +	SMBLITE,	/* PM4125 - SMBLite IP */
> 
> Avoid tabs other than for indentation, please
> 

ACK.

> [...]
> 
> > +/* ================================================================
> > + * SMBLite specific registers and base addresses
> > + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> > + * ================================================================
> > + */
> 
> Please follow the kernel coding style.
>

ACK.

> > +/* SMBLite peripheral base addresses (PM4125) */
> 
> 
> 
> > +#define SMBLITE_CHGR_BASE			0x1000
> > +#define SMBLITE_DCDC_BASE			0x1100
> > +#define SMBLITE_BATIF_BASE			0x1200
> > +#define SMBLITE_USBIN_BASE			0x1300
> > +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> > +#define SMBLITE_MISC_BASE			0x1600
> 
> Do not hardcode silicon-specific bases into the driver
>

ACK.

> [...]
> 
> > +/*
> > + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> > + * SMBLite has NO pre-charge current register at this offset.
> > + * Do NOT write pre-charge current to 0x60.
> 
> The last line is at best unnecessary
> 

ACK.

> [...]
> > +	/*
> > +	 * SMBLite vendor bring-up register writes.
> > +	 * These are undocumented initialisation values derived from the
> > +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> > +	 *
> > +	 * Float voltage is NOT written here: smb_probe() programs it from
> > +	 * the battery-info (or leaves the hardware default untouched if no
> > +	 * battery info is available), so an unconditional write here would
> > +	 * clobber that "preserve hardware setting" fallback.
> > +	 *
> > +	 * Charging is NOT enabled here either: smb_probe() enables it only
> > +	 * after the float voltage step above has run, matching the
> > +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> > +	 * chg_disable_votable).
> > +	 *
> > +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> > +	 * hardware status registers downstream -- there is nothing to
> > +	 * configure there, so they are not written.
> > +	 */
> 
> Use AI responsibly, no one is going to review this mess
>

I am sorry for the mess. It will be fixed in v3.

> [...]
> > +	if (strcmp(pmic_name, "pm4125") == 0) {
> 
> Huge "no", use match data
> 
> Please analyze whether keeping smblite in a separate driver would
> be better, there's a huge amount of diffs here
> 
> Konrad

After discussion on your comments, in v3 I will be adding separate driver
for SMBLite. Thank you for your guidance.

Thanks & Regards
Raj Aryan
