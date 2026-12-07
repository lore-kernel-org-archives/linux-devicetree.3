Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647696;
	b=eYGGkOSjgzVvT8AFhURk1RRo3sP4+C0/N3J1i3H+Y5LDL+AlvIFwYwXn6E5MSJPaC6Ik
	 k05vbVLPKAB6xifEeJmnc90e1QWywT+Ated7yMeRkGEXXELcK/hpIiaEdfqKashu/Msym
	 581NNW/Y8I7plDovxg13rymqqhMNVnQWA045D4AFD+tNqvf7JBU2D0Kol2In+Y8y17zsW
	 bSlst9GNVuNTqERxnIkBKIGjbN+s9EKyjhnPk1o4MZ8T7ir7aFdDLVU+3HbWgdAAbjFqY
	 mllIsbGueWVDR7iIzoYhA9YSfILgXc123Dp0D7XQjM9KZrodC9RelxOaN/02YfVqdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
	b=Fxx8TPlyDYxipoiotFM0/qfW/jZkLubH9vDy++X/cykjtT4kPn8ZKAR+3imuB1iQg4gP
	 HFZVjDf6g5qytXWbK9H360H2lIaKniOg0EHzhLdDwLJ12Vc1R2+anXseRIfghycM+ln0O
	 BzWirWO21mZUoOe89idyDOodLbMeuEFjBfbV9oFff+ADOM1MpRmS6h3EpZQ8qb9SCwLKT
	 DUKNJXUaTyic7YTS3j1OCx5l1RcZsBeCYGrzM+IszjfvSADYQnH9b72VlThUW5CKAOj4y
	 h2hHqZ8W5AmgD0wLaB/Ap45oXtNYF5Hby4rfZnRd/eLP40E4qm9d3ecQhpRTlCvxt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD7D606A680
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD7D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7Pi840457
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=; b=SIcOg2TidJhgrkzT
	Gxhoe21vpVZOc/DKtc4++ix6MXEn9+8JujlS3tTrSB1eCoEPXesEFU6X8xSpTwd4
	7zj4X2j8ML49qP0V/eZfG8TH3tUlmC2GMVqYt+NeEBXu8HA/sjmNsQuLWdaCzL4u
	eCpHqGMMV9A5TXBlP1rD7lS8UZkKkT0UyXod8JXd5yb+DyqEYpYOXLFJksuPCaDl
	xOd8YAroVeFOfGSHPf8phlPiz/4SG9i/u2A3m8aKP6DJsXV4ukBjl7lVWeA7hN3C
	mlMttaubxov95eUn+17pKR16SOFK3ss33int/U2angybFx5kbd/nF5xm38ZpZgOf
	RX1oGQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so6635111cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647694; x=1797252494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=FVCNF6uRtzGWSWax8ek9P3t7xtC8fsb1mZ24tu2hCoDTVVAN+B/wFCPmLVHBItIYIC
         FAspLIin4GsYqt+jsFld65ozk8ojvuYZ0vrFCAT7TEK9fkurRI6vI3+o5DU6b4qXLsJa
         vc4QWenspMYi9vLdlkuBh977poVUNcCV05yRrLcKTaCjYnukLou/xBhQNFvGTKz5hIKC
         ov4N7AM7VhCBe+iNu49jrxohbbZ9KL7I8yLn/u1X+XeqwjgagMdrqsNMgorJn8e6923o
         4Wyr8X8Wg4V7JxWqJO2kQtNsdz+8KF73g5IArNiEQuFW69YveIY7Qmep5913wTUCtpwz
         GT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647694; x=1797252494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=vijLePWpGhMYRWOv4uYNpbg+zh4PtUZyUbMb778K/0c6Rci5ARZlVE528j6ZHqAIfp
         ac0NYgThbjIkH/ANIluutQagho6FBlcf/jTmK47x8zZGggttV6nrgZ2fcAuh8u6d7IcJ
         1ONGWInOpkf0Q18iqwwVN70P7fLGalwIZZSl4ATGEyCTiEEh7quewpTeib+J88CqyUGH
         9TgGu9kKYyrc/bQgqsqx46qjKl+srXsDr/vqGWe1CG6uVihJYyzyl1M8THohF/Uizl0d
         y1lAI/ZHTcJX75+rto0NojmFvQV3w+DEx9E2JYojvHFyg3Qsk2X1FdlWCZL2VYXy2nN4
         7gyg==
X-Forwarded-Encrypted: i=1; AL+hErFufUNL5AxFnPS5DfYk0e7QbTtxYy5Q0lAgGRIvUsHmhpDiaXFho5kd866G8O2nnyuzGDXlVoXM+2D9@vger.kernel.org
X-Gm-Message-State: APuU4Z9/UW7HSTNvjUvdil3IEGdget7hlSStYrGn8fpYFLXuXHRUcavn
	CsI6sCgaR5515XysKmect8z/CLdqhxPjp7KUA4xxX2jRy61dONoSbPwZMVpviMXTvCPQKPhh+cz
	pVSUi/nc7xYAsUPocPLrgc/G8eejMBdSQFd+R5dWD9UhiU0gWyRJXXd0pT6CofBTM
X-Gm-Gg: AZFdTZc3VoHJssqdiu5qvBxoVqn+egCCJkglJnvh8+/US/JEQ5RVNDxCS2K6HXZVmCa
	5WFBzu72Ur1ZT4VYjHGhhJyO1zywVkX57ACD7dL+eek3mtrcakerYuM4u9GgeFvD1fLr09TxpsE
	BoOAz2LJodQInaOVPs1mczh520FTUIW3PHo3K6EV1YIcdi98rBmZojWcA7VJtwBl5AksuawplkO
	gpXGNbrKDlDQtlNkRgqaskNctffJdPsAUKIIpgLVhzgW5aN1TIYS3U1mxsVzKCnsu2JLiSMUG4g
	zPpS9OxU7AlWM9nRRTH67OiclOJjmuen4Z9bOsP8wBmmVxYhHeFbJ9oZSXZXnVtYudG+gGgs8ak
	sspBksxcXFzCD1mfasNmZISpeyK1KOmEbhsEnV+4yzq5S8zdb0oSIlUW8C4m18TKXY0iWbQ==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105142071cf.2.1796647693696;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105141871cf.2.1796647693322;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm422244866b.52.2026.12.07.04.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:12 -0800 (PST)
Message-ID: <f8290ddb-3605-4b05-92d8-d76804f5351a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:48:10 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/11] soc: qcom: pd-mapper: Add support for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXyP01+fXuHzjB
 c8agOvGPWMY3Yb2wPsfjNy4GBhRj0rzRBGJST7Hd3IBRevrfdktqAHrBWsO40TriOkEpGZR2He1
 s6jRfQTOZATIh9SAYU56x+Y9WIXKv7rpoI/+yXtuQv5Gu5d2w8E9k+DtGruxl2eFGKoeNKJN5ob
 CKOrHWLlvE7oWSQpx3H5BqEBUkPHoCYtb9s3TodQXrhUQAQw0t1RaKgd0E4jjfjqHSC9abKMb2a
 2CAaJWoxlw588OnCFRnpzMWspfLDLDn6r+pEFW0JcSD3N5IzcXo0zTh4sxip/oumo74pevwXkkP
 00v+nMgn8NqETi7Ea3VrYvsTI3fVjRavpZ1TW8rRpQkEwEEHgbStpme2l91bntoTE2UXkNFPLD7
 bDYb0Zk+piCDE08G/yqGOiXNYFHyeyuYJw4COUnngKVP3gS4M7sjqAV6iuxKeDNzUyvhqeVkmfG
 ldDsbnG50AVPW3AODsg==
X-Proofpoint-ORIG-GUID: NySqDoS_4_KRvHSB3wVv0myZ4yX8QLSM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXwL67mxDOHj+R
 KLo4+XaEAT76K+1chXCI6v1grSE2T4chCx9qjBgeyObOUfZXmwap3iqP8yz4lPUorfKu7bh4auf
 FeIa6HsyJtGKbYgf4dFRDHxudvRjL9A=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ab0e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=JMGseMpq-khxAYLMNQgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: NySqDoS_4_KRvHSB3wVv0myZ4yX8QLSM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) has the same remoteproc protection domains as Kaanapali.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
