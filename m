Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930458;
	b=FwpgChSMF7KZCcqwZRovzOTm9aVyOEggzeIaw/K6yTa0czNESa25faRLEBohhymgWAP4
	 jptVuK7a1k+GpKiNMabWcD0FIx3iW6Cjvw26fehgVbfxXKntAIiyR9fY4XuReDi8H9z0Y
	 XmUwqF/S0R8V/95x/6p54c7iWurz4rlSXzdajR1ZDUcz7KyWcbpae6ix8JABPxoPJhKhd
	 sqUwLAmAXwhhXt7io4lCkQQztp3V0wg12b4qGPR3MqsbBXWrvu5VpdTM6pfue4nUJjECp
	 Vhdm62Ctlca6fiELhfXQDV29VSXyZJ/2mhEBnDJC1/eEIVjfxzLAqzPiI3BP7AERi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
	b=cOrQoSNPMFKrMCQKqp3eGNpL/+CH71z6kGMa3ZXqC37cv1DkNVdJEMPg0P204JX6saX9
	 fg6rFeYg9UcCZOYUj2GUNRUfSDpUTaiHic+82japyKQDs7XgIoC3/CEXn6HaUFxkcqkbm
	 RO3aNUm1GgcFQBxG/O8lTjFZlkGdLDequVkpEnVyZY0ennyBJ3MBHwW/KuqWseiGfFbCs
	 RasxCev5bOHpYudkpNDcbVhfTwfhMjVVd+0i1Z/DwI/FMP4WKW+y4pB8DIWCuAk6hoJG1
	 qmOqCfqIfOL8+Y2085fk22idXw+rIaaj3ZhbM7UpiuLjaeyuOiT6y3IlQiJcFe8ce8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F376606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F376606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWtcN3228260
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:20:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=; b=nfIBr8YYqlhRwpRq
	rzdNt2YHtlJCvXBj8FOxB/G65tPubs1YghFC3DqI+IL3addwulnGdgwUFIt8woTY
	RnTIjoJ6E+/+Ri0GGY2NVxTRH9FXuUcvguq4Yo/x75TkLOPyNDcjlLqJlvSbu8SH
	+SpnmsCCKPdQsNL5IFkGThIec5e0O/75SlaZQgdo0Uma93xgZCUMpJRNn9WiH4m6
	dZV12JtDlcJZIZqI4xYSEcLeG1XXCeZ3kT5npndXrd8H/vqrT/f4CtIub8kXmJX/
	qmc6CT7DxzCppcy6zy0ng/58lLZcJonnzjz3Xtq8gqisLjnxreoekLtG953CZF0W
	BYj+Rw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg9jh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:20:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso165635eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930455; x=1797535255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=S9llH4Gunw4Ynu8jJocILLysOmtJQBwSBsyV/ah2vzAqhQYUT5aHQOW/KBOW5rouJY
         97GuaipdkTGHm34tvifCVK3GlBPRAPFciF0ZTQJgrJ9X67vzXFHc0zkVd6nTJ9gnW+6F
         I+99CbfdOdepdbD+huO4+vTTJr7wYuPp3JwSY6YovdRdyyMyQUMaHeWGdFx7sF8Fd7uK
         P6QGqp2+tPI+sgubOen200QPJC4C3LM4/p72V3OFxuF+jsFdQkZvPkupmJiPRMmFdCPB
         5AvxAxvWn+7jC+SW9rY82IfKzyrHwFDFHfZHGmxdX3P7eeJ0re+6xKQ7NbjOq6UhBSR3
         aTEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930455; x=1797535255;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=zWKiRDAkOSpZWBZdSQ5RqTVsmwSFple1gFu4IizyxWLDlosBGl/uditmHQCXVRyJAN
         UHd8TsCuPr4XswedR2diUiMhPV5u0wwNeduUH61Op8wCkBQ36n+7XbhgJ65nV88T0tBd
         Ppzwh86zFKc5qmQ6JX0vP+n36gSXLSFnjTIpcAV8R6cntZCdani/5bXP9np7FQTcTXvd
         z3tKbAgHaAx+NB3/Uu9JH/kaJAMuOp58lpQa4xFNdDZBJrXWlaOp4d1wmOZsii5UXzsU
         ROjE9+aMsMKNUfQrB8rJhRE5bJfyhcoOJQA+Lcbt91hWPcEXIllPSu6s/YU08NoNI5rW
         WmrA==
X-Forwarded-Encrypted: i=1; AL+hErEOV8//Rku+/Fr+sx6yy0lRZs9SmAosa2CIHWD30IeAqgTLAhVLcyo+VegkjmDSe40sXbGgQGyMDfn8@vger.kernel.org
X-Gm-Message-State: AB4q+uGervGDQJNlP/CdVpxHADzBXb7SVwnGe5Xss4b4xSTFIBAWjA8S
	EfgpHvgaZns+2epIWyAuBS1pxzzC0K+OZWxi2K9xaj4ePVDtUYpBbzmny/g/RMeNnWVo7U2X91R
	jWV4AstNqLS6I1xcUiZ7qNdRREQL7VGiDRvQ0A7FtL1KIxygwtNwtx7sKPaGV/2JG
X-Gm-Gg: AZFdTZeU4iobBEQ7fDwZZRwoGDIpf0wASRnp5acjWnrPyIBVuGWTtotihJ7b7JLBmfa
	ovVEcaVn7G/deHobT3kIG5gqGyCCMsbFPFi1+l5FZ8B3aBHBFMBMnpihMAC66UO0yDS5na7tx5h
	n3f0xQ2mXNYXRkJrgNhT0WQ3ezfumcNfc7LS2//6ldd8dUeBC1ZtCIeIAYmyG+S/7R6OhiE+pEk
	/zgTAockMI/2zfexDPKzJG/3cn/s8ez08Qe6iAWtH7CoVjWyErZXxLxKjSdSssywThqAhcAkgPV
	oXWKlX1D5PFF/F3ZdjFTzHtp6RWbSx5qecoLVd+mDhKT7yJPNxv2BrSbtO9LRTbBvw1B7Sb31fM
	MYFGrdRG7hFcAYq9YtJ+xnOTSdH8zKCl0Z051Y14R4EGByhZGGd8wQCtpyge5c7/XygeImpa7BQ
	==
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72626eec.41.1796930454910;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72567eec.41.1796930454267;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61574bff0sm523314c88.9.2026.12.10.11.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Date: Thu, 10 Dec 2026 11:20:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM
 protocol
Message-ID: <20261210112050.0000515d@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfXwa3eSINeNZ6/
 OpLidzkfN73XJOYDuqCbQ7ITH4WEoM9UmprnWvqXVPob0KG9nATk/ONmZcaWeWQ++H1+e+0hL9d
 NU3WTIWkvHZPej9s0PWfWs8ciiS1FFeTlP0Kp9NdIjD4yY5xPzI28sub7aFKXOCJVnt2knmE6Dx
 ta9fxPNgQbAn5aOfTAtwhhd23H9eOFPdHLbs2swQQSwiniQ/ZszqBiEVZAatsObrIWT3v1X+Uys
 5ndzraD7byCKLgjv6mrIqt8EIOADS0p5/kn6m4hRxhyfWPBjPBCCsq+0tWxdrpJ1ZuIBNWd+iQQ
 7MjWY5/bAaaCRJPU9hIUu5rqqCN/2i+kPfQ9oYxQcTnxKMJ2zbCM7AMRS0DbkJ9kT22VdR4kX4i
 gH2ekxcOAHFdG4Lpzn+nM0QfvUxzhN+k7D+XwXB1Qm3tpHjwELoFAEpnS2rk7T6sv9k+5DGFoLB
 s1cbXSghN1Ink1ShLbQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1afb98 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HheOeTSIJhPMalFq_oIA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: SJ2x5guMxhGqHaKjMvI2ny9vBQ_dsYTG
X-Proofpoint-GUID: SJ2x5guMxhGqHaKjMvI2ny9vBQ_dsYTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX9uI5F1KhD6hI
 luH/HUZRMTufMiJH1blbf2xJxyxRORUQzIxzRXY9IXR7T81KoHO5m5Nz3TpqsXsXpF2m6qTiN8X
 grOR7tTqCoezCQJPq4T2HqzmA9amWYI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:16 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
> 0x1a, which lets the OS access the registers of MPAM Memory System
> Components (MSC) through firmware, for MSCs that are not directly
> accessible from the OS.
> 
> Describe the protocol@1a node, so that MSCs can reference the SCMI
> instance that implements the protocol.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> index 6fc44105f1c3..098ae3f74d3d 100644
> --- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> +++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> @@ -324,6 +324,18 @@ properties:
>      required:
>        - reg
>  
> +  protocol@1a:
> +    $ref: '#/$defs/protocol-node'
> +    unevaluatedProperties: false
> +    description:
> +      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
> +      of MPAM MSCs that are not memory mapped. The MSCs reference this node
> +      with their 'arm,mpam-fb' property.

I've no objection to docs being here, but oddly there aren't equivalents
for the other protocols. I guess because they are documented elsewhere?

> +
> +    properties:
> +      reg:
> +        const: 0x1a
> +
>  unevaluatedProperties: false
>  
>  $defs:

