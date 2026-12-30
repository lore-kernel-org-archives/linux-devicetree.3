Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624011;
	b=y2BP51shZ0RDPsNEo+GFoxIj74Ufsk2Q4Hn1TJ8QdFtI/JCapUfIPoG4nulnbS17h05f
	 6K22qijhJ/UCWREKrDnohgg6UMAuqUhQ1fu3KB2tMtLzqYszIwqeM5Y90UVp7iQJgnPIe
	 Fxgu2UpNujxgoWzooVXYVjkmBkpUza/KmV7dtEqMbXf5/mq5ygTGgTuFyz7+NDhkGUCc9
	 iyl8bq/rIfWuVTMxh6Pf+AgxiK4KU1HGXKsHF4NPMRqlr8OpibNDVMks4GSzv26i8p6XF
	 WH3uu7CBHdGo/mRN84iQK/+1AwjijPrfxI0Lxz/6mBJGyg1LgGSJhnooU2mJtF60Q4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
	b=dKUJfrDcP7pC/fL1+vR9vuEd10IVIE/1roSnRM4eKxUcBNMNZ3dWBfG+md2pwAS5PSmb
	 sXHE1nmLCM/UT2Ao/NrXuHKilQVm/XfvE9wBU/K/s0QgfjNIdPsxBMhTCIuW1aLsY1EoA
	 dAt2KcPDk9brZxzOQw31U4FT6xWYHx+7Nb+lIR/a1bCCjNuZs80wwTHJFE6FChWCN0zvP
	 Wyfl4P9c6PPxzxy6TxrY+nyrcvNOyDjhyEqyT4/nX1GW6XJAy8ARK1xCiTzhEI7l7rLWN
	 tUMCnx8ein8SvWlbfpdVvtxjz12N/Kuyf4kbqCkKFWmLUmHAbVIGBe/irpH35tgqqJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5D6606A6A7
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5D6606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aDa02475543
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kmaPvtm7YJ7twi37dQJCTyXU
	5UA3S2kXsWffcr6EHCQ=; b=LdTaEqVy7QKcY79uKIDtQxBMyXgpGX0rP/UwFGz9
	cKAZF+2U4WVlmurX+x+haQOaPlCEjleFYKjnnNDU07xpZH52LrwwuEQLgp1DCykM
	/22Kv7vMT83cfhrPLLgsjAgo0uwzZio1ph3LFAv1MMUbL4QNdRGA51jMUPBqktXZ
	lWTBPQmsHhVdTah7RyWuwyaF6GjdkarpBKLSWY47MuPw2UgZjomLwDpJRuFUG6A9
	F4bYsIElfrI4JMx3gZjDkrgDXWOn/PnlNAbodp+bqREDAJLCeNK8MM/YyDtCUWGS
	KLOFL2AfuiMBYRH6nFK5y6UvPcOQ1cyeHHA68sWWyOD87A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne293k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:46:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so1752762b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798624006; x=1799228806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=MSpcsLAvJ/SX0x1eYbEhvCLXAksB5/o0gLjfdNnk2gKRm7DCSs6phguu5lkiOz1Fyn
         EOnbohPqCp+al6w7CXzUqBfGYg+QyfZMYEPVMztFugj+a4FtbyAhptgR+j8NsHHds35r
         GG5q4cFvL8Uf994g3kW8bAFX4YeRphjaG/qCxkJMghJDovJB9mHno15c0APP2LwhWZzn
         ILgYdHxJ/bRm1aIXaPtFrDQDSS25RXfNZ670sVahYjYWVWkGTONprQwNWinkczJQB6j8
         3uo/Tpsf6PZYHmHLiVKnj+O2NkOiSEFDtlSfHPY5bc20Z3xG5WLDfqPUfy/qXyjWfI/1
         kgiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624006; x=1799228806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=iGO0kDW4LXWKzrgqSNXolJbP3fZ4fUDc/W9b6qEvjaxmFZpBGT1McQvT1I02BR/GTZ
         sF3rjGokflWALp4iqueJNOi7J86EuWr0eIR9PFX3HT1WOyJ1hi1u3lqHQ4orvSQKmuTa
         XOe/7JlOpXCDSMPJ0iN0v8suDrpRI0d06t+YEUgUNCJu0eLDwRm75JWVM45ssBuBabsF
         uhcd96+aKfxU7v/zTJgMTBPxKQv+WHl4LkqzJDEiU/njytH/D9n8/GL+vlIRZPz42Yyy
         RPIxX+aQSy+/3aUQyfjWmw9fQnZbe9EgibEZZP71Ugd2bXFerG7sI3mpzmeLp4+cM5nE
         Ot3A==
X-Forwarded-Encrypted: i=1; AL+hErGvFASaM6LXEdi4WqaUbjiHS10MdUbJKXLggjaB7xpY4xiZulN5bLgrl9AoWntIh5AHCm1kBpu6pBg2@vger.kernel.org
X-Gm-Message-State: AB4q+uHKKWp12F5oUt9qL3F/n7srPGPMp4mbbc9YqWerUaUn6WEVzCgZ
	och+ngPu1jByhkpRM1O2ttpvDV+dFSZbdWHuEzpaIy3p1sdVZFaZyY260g/Z9X/AJSN3tgTR84U
	2n40VuveNjTd91bkJoBXQ4J/rhcRdKVsZr0dox0PSojx9qEcx+4BgEMunbaS1wfPw
X-Gm-Gg: AZFdTZcmv2QAtgHl5ymop6WZp3ujwiLaozU49QwO3oSX5BUHFchg0EGDh2hNIFfS7RG
	jZG/PK3YQNIiDe4p+Mdt4gJVjeTmCi12HUsKtlTryPKxqyeiGjPHMkKBQEy5aFhWvNOSVXOd21d
	5GhUzJoEmMW+i/OFR8x64oYy8HOogw/WPi4S2HZ2TwIfSng3U9c59nepgefQOWJmD28vNX8TtDX
	3E2o3O+7HkvTydqG1xInA4VcYhn4fE3FfEFYRa8lLz+W/iDG6T24xOu/aFN7XolrKGOcuYXH8UB
	x7Wx1M7V1nB3Zs+iYjoleK+AOMz/yIehszEaz//Q4wj2pKEWLkMlmgRvmeconevN5JaSw5Rc+69
	fstaCSR2sGRg7l2lKyvTmQnZ4D+kqgcFjiSVDJXOwOiWNpJLrAX5KpuFpQCIf6+QBHLuIoNH1s+
	tsiXy84y1e
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725210b3a.34.1798624006290;
        Wed, 30 Dec 2026 01:46:46 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725184b3a.34.1798624005776;
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm24209834b3a.30.2026.12.30.01.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Date: Wed, 30 Dec 2026 15:16:39 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
Message-ID: <azTS//a9THjFBUEO@hu-raryan-hyd.qualcomm.com>
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
 <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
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
In-Reply-To: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
X-Proofpoint-GUID: EgOLPSbA-agKfSZdbI45UlRkyWRAEJWu
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34d307 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=8xc0dK1XP5pXNCGLba4A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX33lLwXQ0XL2V
 quctWMH2ZTSFPuI/y/PqQnE/4RUVq8xIPBjQT8Po9w3Mivs/xFREAXbforZwYYMI9fC3kPDXUfy
 7gahmx8Mns8KaE8CAPoBHFQXTlSLLjA=
X-Proofpoint-ORIG-GUID: EgOLPSbA-agKfSZdbI45UlRkyWRAEJWu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX/FIn7yOp0MEj
 SaaxXVYbGe2TSQdaWrHgdli7v4Ty7JwE6g6uzTXg91jKEMbEeFOQldoucj4XzjuW9fMddX6szvX
 MT3zEOdnt7aZhnnLT1wd2FOnPHtLShNkQvNO1I3p9/7bN89S5nxCFgZHKpgtOHdS5z16nif5GXZ
 8i636Kngr5j+FV/86QgU0Ff+H+g1qkEdgWcRoEuo+mUwztOkM/MMkRSvS3JpIwJTvTmazFmvQww
 X/TV44hk2Q6HEhvetd+2BlcNeWvH7wjm/sL1AA0mhW1miLzX6Z03f5vNXVHQgILRfTmk3tNl7Sl
 GJuo0H1ZHytIUvWq2oFloDmzEv3NMDN2Hwonz1nnnFR4Gvw2gK7QaR277Ns/Bv1oiVg/BB2fvwi
 CBZhvbDeNzMwKfV0GWNhgy4F1Cmd3JJhWRupgkC3Am8Y5Mn6Rv4FUlTNd5JL6XflJpjXdBGuVBM
 mTsHUDnbxtGg+HiDtvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300036

On Fri, Dec 18, 2026 at 02:11:10PM +0100, Konrad Dybcio wrote:
> On 11/6/26 10:13 AM, Raj Aryan wrote:
> > On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
> >> On 10/29/26 2:47 PM, Raj Aryan wrote:
> >>> Add ADC channels for msm, quiet and xo thermistors along with
> >>> their ADC thermal bridge nodes and thermal zones for PMIC
> >>> thermal mitigation.
> >>>
> >>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> >>> ---
> >>> Changes in v2:
> >>> - Moved XO channel into pmic DTSI file. 
> >>
> >> You only moved the channel, not the associated nodes, please
> >> complete that.
> >>
> >> Konrad
> > 
> > This change is specific to agatti QRB2210-RBI board, if we move the
> > associated nodes in pmic DTSI file, then it might get included by 
> > other board files which might not be exposing them.
> 
> But that's the point, the XO channel will always be there, no?
> 
> Konrad

You're right that the XO_THERM channel is always present on PM4125
hardware. However, on other targets using PM4125, the XO thermal zone
may be served through adc_tm directly , in that case, the
generic-adc-thermal bridge would not be needed, so we should not add
this in DT unconditionally I think.

Thanks & Regards
Raj Aryan
