Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814610;
	b=u5guX9joxuBTp6zN5BgltyzsnHmqsWaDlpxJfWybMivMTTP7DVBxTPCP1r0Cp4jT7hmw
	 SOcfSWSFaKk4H0l6vV8uZF/S/b6XVl6X6Weu0hwmoP+9zih6Xj2/2lcqeNuxJpzUVohN+
	 wzv39m7Sp+c6zvmSFWXtBTtaw4eF+0IXmoNteg3aD/yPsptQgwkx/a50I4StmLllm9aMx
	 nq45ATcBPmBHFQpc8fd8gSPjELa4RoBQ1y/oQtko3PmRYQIK6REYG9OUUA1QyS9oQfiy0
	 Jy8P6A1x/O456cGk40WN1OOuCEGFVTM9k9m0dTDl2vQUEZQRWIyjPNSFXZFhhl8ON+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
	b=tT1eJjMCtwtoOID9xWrIiXAQtJxHuA7brGHjAvVIyn9INPuJEM3sBxRjvPDV+q77yyrG
	 9c6LalO6+dsNOCoVbJlmVclPg2snxGGBei4gKwDQSFLMiTRTKXJst9wZHoADG0VAhrmiu
	 fnBlZo8NRAXyIEruZkpCsehriwFYc+8OIjkOCNW4+mkBk5llbS9LfAjiEuHW4uwqNbmPX
	 qINtcM3ulrRHC/gCoszkQ6lEIqTGTp6GR6w28mOkr5gF1Nsp89MURCGwhPwZfrGMcBOWa
	 WJcC/EpzVZR54av+/s9oygv3W4TP5cU9QI0GOgGlM3xPcd8tlXvAHKYfgtBhjqcQhxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFF4606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1sy6ZfR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR83KYtw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASEQ02324387
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 11:10:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=; b=P1sy6ZfRjpApaMOE
	Uc7Tm+97Xr7aM/Uz3CXkvPhnPw2DwyJYfQJdTILT4OCidtmVvGy7AxgXtWSu5qHB
	xtMls4MZAnVmJO50s3MIRzMxIpKV8+eZNjaIKLvK7fTy3ovwdfi7iaCac34Oz1l8
	RPlO5SUT/5GyVI21Ny5z7DNcNwYocxpzOYiTsU8PxBSCND10Ev53yafB22FNakzE
	P+DkmJ5T3UzkPuXHtlzlFBpjGJhSM4HU1wr6ytipDDlQqeVN++ydcBf0RwMISJ/j
	y3bhIFbpcQfg5oFbeimc0GhuC0NAMuYEOcqh6hPW9GfFmoFDRoCT4SFfOs87u4Nc
	9te7eQ==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgysv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:10:08 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4574f1cac98so832124fac.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 03:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814608; cv=none;
        d=google.com; s=arc-20260327;
        b=fkyoIk/m8NGzWvvY5v5nRvsjFWk6NAgWVkKHerf6f82ZvTEyO2BpH1qIEknGt6vw9N
         P9MQGhzGKNbEGr7URq2XhdTNrX19QhkAPL8x8xR1zRef79eLrVtrvIvVwq2BYOW9Dast
         HWvZHB0BvhlyPWrMQUmpwc9lpPGlOvfNDMS2Cbe3TL8BkLbyJhcnXtZF6Li6CwWqXuF8
         OWJ6+lSOPf8ljOs7n76qS0UzJ9Rt+mX4jWpj+639PBbDqMerYjJqRNSQ0wl+rbwxOYPe
         NSow/eObYXXD2S2kX3bbXtCfEHeaiNPtxdRFVfQ9NhRSGek0umemiHtMnr3bu8BLxvw9
         hdlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        fh=as0L42rZyOPHfywkPKKss/u7n8BrcZqW8pmK+PxiuCU=;
        b=euf9ApXfIOyZzEY0PUHZ1xpeVns5NfMHknnjxFhstr5QAsY/5fhT6Ilh04rRi/pArw
         GF4HaoQJ3SoLFdRSL+geeP6q23Lmgc801q3NomU/Ly+F0xGZGzemCDaptiP0LBAhd/cC
         C4wLzTzl2kPiAZUOtZtNCyfzbFpctaw4cE3yqASwAIRPZS5Ng5PHSJGZ7Afsv4agTsUv
         dOy9XGyL98TSvrj59bo5nbeAlnolW14ZvhRBbqvV1VwlIm80j7bLHv7bZlzcLDVsx10k
         smuT7+rJwdcIjkYMIo2WlCSORetkZeqk8pu3EcjKggQ5Cuex6LoxPNEW/gDkxSgPVL8S
         y5Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796814608; x=1797419408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=XR83KYtwi93ZsWus4bNYPzp3iY40md/2SHh+xitured/z0aKKJP+lSLCQaoFyulWeU
         3u4Oh3QvSjT+Rv9F93ggX5V5C5kr3FUxVY6y6jAl9j6uNrz99OaV3h34+JUzbxlzXhPY
         FBAUSlAIOsfUcb57gAIKMvGiBZ8ZSzRuGdtqgOZ/NMWPWHLMg0BY6ITrtD2JKzOnVzBm
         bYJFBRld5/nHH3ikZ7j8qDNEr0x3DRDcX3qOrn9QeQI4Q8Ml8dAxkVg3imx3TPP7TkJC
         bnRLzwEmfsQxQMgZV8pUcj9xatCJnTQIiIwiG1Ob1Ls5t24ylh4L74zxNQrp2UpDwK7F
         8Anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814608; x=1797419408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S44upMRARMLp9agS7ZYPa0fqlTMvwwBHwEPgUFZGYZA=;
        b=mRL/0IKUvdbEnmlbqH5fYokjpWKXxChBe4umaYLMXbdIgX0H15sOzdHVvTzY+OzZgF
         LqcuK7mjSFcpSfa85aXmuOrMQ0OSQjsR0BWs2nluzNQPsuP/mIRix5QgX7+EjX7Q9kvU
         Q0QFZv5dL0nHJcmXRhaz/v2LLjW+sL/I+4HbToFW4B7OCPLWJs7vLmCEcGtCsSdfuqsG
         OhQlqGf7lcdqJc6l2JsT1cSpaDSuiFuLTGeZrbo+g0RjGfG7fYTc+ELmsxxmVT6VuBrR
         jk0y/IXJsD+5KqB04+apfwyO6BjrN4KYOU6cb01EWZmC6nCyYfqTO9QRo2OPESJbe6C2
         6hZQ==
X-Forwarded-Encrypted: i=1; AL+hErGatGJoKs4kiYVAuvBOr/y3GOIjRL8Kj38KW6mbJsrD6HNk5G3tMXJrf6SPGpvr2PEhSoNqSEEcIK9h@vger.kernel.org
X-Gm-Message-State: AB4q+uEGAgF4lrVlA51L8RMjzblf3DMYGNWI/8SsMra0lYnDENxVZytZ
	zH3Qeu8M4LsRpYc041vFHlJEIoZDYM0XqDSHbr2G/0dJDDphepUONg1lte+fnfLl5050UhLkEsd
	yw2qkvB0JxGm5dAawh/hxA7HXk0GKGnaVEZ8urEQlUI/RmQzOEHOojMUZY9hu4j5vHqgEx8Eoov
	/+Bt9M5hvZ9eKsCp7n+20mMcwxRNs7wVVhL1qLWXY=
X-Gm-Gg: AZFdTZeTeO4dNid5cRmsvEuSvr0ZbhHYlN5pTODNyOTVtCp0tba0XjLqO9CASZEvmzB
	5aNr4/9ABEojqfC946tGutL+XNeI/QFIRD7lD2xzf+7/3qBx0EDBESMuGIBb7dpwY8QBifAGe0B
	73mcGfCduWeWkTFBBr0I9vKB6l5dra8w30hR6LvwC40opuZkbkmA+YhUQ=
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id 5614622812f47-57f93f01019mr1860334b6e.53.1796814607795;
        Wed, 09 Dec 2026 03:10:07 -0800 (PST)
X-Received: by 2002:a05:6808:5094:b0:55b:f88d:919f with SMTP id
 5614622812f47-57f93f01019mr1860288b6e.53.1796814607121; Wed, 09 Dec 2026
 03:10:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com> <20261209-didactic-eager-coot-ae6f5f@quoll>
In-Reply-To: <20261209-didactic-eager-coot-ae6f5f@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:39:55 +0530
X-Gm-Features: Aa3M54rNjyBXkmcl_mnU9S50g7r2nJ7PFMsLe5BNp27h7prGw2M9ylB2uUMYxw4
Message-ID: <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: nmc9IRA27HupjDl-H33Ohw5KcCEcR0VS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXzV8WL2zz6kej
 EToaqL1DIs+EZZQbuiB/rqnmsfYxJ6J28Mo7bBVSz15stRbVUdzRKYpAywoKcLGR6cqUlKdTHKz
 qvCxre3gJiTLqyqyr1+XWaAHtesc+16H/Be2bswmi3grcTg62JjxljMVMAd1O9n3NMLR6CdcOuQ
 r6fNU+Wuka/SEsFrmPPetnbj1ljUZL9gjfIskXphVvisZYch4d46Ojyk8fPhXPihwFNWzB+hQP/
 Tw6Y3Rqpp23fZzVcp/0bTBDSgV9O2gbflEsY5gimvTn9mkMbuLoA95nYWGr705fO8twfLdMiAsR
 dt0dpeoH+exdYTMeurlxKpRFst6cnlOcC/pFISDc/djUCSSezRwIiPStKGdhzhuJs9GjUmsLR7K
 4GzUve3wOxeHJanMTdZS/MSui11KdeqCZIynaDdXbHCLShWbZltq6zjgUnvMdIEVX3qNC0BA8gv
 Wf/5/Ls4+aoEswItyAQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193710 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=pUzeMeRbgrvGF5D9xiMA:9 a=QEXdDO2ut3YA:10 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-GUID: nmc9IRA27HupjDl-H33Ohw5KcCEcR0VS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXxj3m8JP5TKBs
 /WMYL47b1Ergd1VdoG5NftvUXWqYm/b56YXHwruhVo50T9OMN3FF08r2LBTXPtaOE3gCeec3NR7
 jZ9LmKxIWc1YrKa15BUFMZYOpy3+3Eg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041

On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 07:15:55PM +0530, Mrinmay Sarkar wrote:
> > Document the PCIe root complex on the Qualcomm Nord SoC when the
> > controller is managed by firmware and accessed through an ECAM region.
> >
> > Nord's firmware-managed PCIe controller is compatible with the SA8255P
> > controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
> > fallback compatible and reuse the existing binding.
> >
> > Nord exposes an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows, so allow up to three "ranges" entries.
> > The controller also provides a "global" interrupt, so allow it as an
> > optional ninth interrupt after the MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..349099e300da 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -16,7 +16,12 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: qcom,pcie-sa8255p
> > +    oneOf:
> > +      - const: qcom,pcie-sa8255p
> > +      - items:
> > +          - enum:
> > +              - qcom,nord-pcie-fw
> > +          - const: qcom,pcie-sa8255p
>
> So how is PCIe called on Nord withut firmware managed?
>
> Best regards,
> Krzysztof

Thanks Krzysztof for the review.

Nord has separate non firmware-managed and firmware-managed PCIe
implementations. The non firmware-managed controller is identified
by qcom,nord-pcie, whereas the firmware-managed controller is
identified by qcom,nord-pcie-fw.

-Mrinmay
>
