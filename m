Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798209775;
	b=uJiG9wo6TmoML1NB25f/RES13dUQhUfmHSUrCqzIBM946EboIvdFfAlDbTaLDj0ibe63
	 bN4phUHK+X9eJ1xsXqYorAo11EF9ZJ0V6WdNzQiqD7lExCShCjt6NUL9FBZXRE791w5/l
	 48nFkqt8Lh54iOt9891CE4Pi7V7OO9WRXWiNCMoGklK0QE7WnQiR8rDVv8oALChcJa0IW
	 0Kq2vq1AMzTQ0jmhLMxgkaJ0RMlp01GZmOczLDJkIoLkA1tr6/ISsV9dmKkOWznj/ICFj
	 mZM9QnRCchq0d1JtO1BCzIbuIYdVE7fxWTD/OVh/pPqrWQQjwNp+kR/kWq589fyLWFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
	b=nO9srzncR70Eqr3NEHZ1AhEoibBrP8h+5WQhifRjeQCUkjUaA7dbeRhlfM/TGx5usLx7
	 VGUjMWs7a9NReoMutqXZOOuKl21NxYX0YTQxfUTbnAG4h8lvJarnd3gYJWs9ZW9K6xbrj
	 EooXVJijW8Ukkup8jpbROWwhrCHfQW3vfJPnorrRR4bcbNjMcvs2klmA1PTuPey8jMjQG
	 KoYJ8fDpgHVfw4Z+I4JpfysQbzNHRJ0hPOvsz2qNzbsk45wGRas49GunfeRF6ySy2Fm6u
	 lTygB5+8EVCb/3dFbayEqKTEBr0gYrm83dhrvmJdxLSakVPtZrQd3ojDlR3IVIZ2nxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717E7606A320
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAmNL3138439
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=; b=WsUlDzq0bocEbHC1
	iLaKDg2AZ4rt2WG4pMXTkwNhttcY53Fjx3Oct2TTOXgeint3r1bixN6ikWK5l7cA
	W1cSaD/fPVPoORhV7T5Oq8531rUMnJbvtuywseakV7uNL7T0dyMDeqxj+kCYiRUV
	ge83n+RwZ8NOyUrW4iXG8emYwJluXNe/UWJfay3jhFe7vHWteoJAlZv4Cikh9G3u
	HvCScYMhi5cd7ZpC0N0B8N423Rn8vTChd8Ofcz1XvIwqlhI5CBzs6dum0vZFUse7
	y42/mm8tuuhkibnpbbwXgiL2bS37bJmFwaJGCMVBT3gBAlgSKHMMGJ3d9Kz0w/4v
	m9fmag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfj9d6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aac41160eso8596969eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 06:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798209774; cv=none;
        d=google.com; s=arc-20260327;
        b=HxMQrWtZoT4pNf9UAKbdaycrB91RIiYwLUA5rr79AkCecviGckKR3/nN69qPapkl0h
         TogfS/S1ycTx8DWvOLIZpMXS6z0LwXyWK2vBlEOHk4Z2Yip4hGgZ5+s2H/f2gAXD+SnW
         Qsy4DMMAcrHPs3nr0NXLchC+dVEqbTYwdvaO2Vm0RhX5JzYKH2uEtKAMa9XRfK7Mhw/Z
         j55jAQRef2yuyGMVOdxwm59HnhAS4TTSqehyThkt3CWGzM7neaM/aZMjKeB5VH/Xg4vF
         OfCBXACSz0ZjBt/VIRc/FVx+McFmOBrCIniuOyN35GITT0aPZSg7qYZGNC/Gt549I/Dv
         f8zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        fh=Z/OgRJ9HOHTnxQnK2gsi1LkYaP8YZFvbYasO87/tY9o=;
        b=baerTdlnfHaE1krbzWlEOqWynGIk3TcSc/hybwP8FBfL/bQ+sVmqEgyILIYowbT62O
         FaOLy+Nz2Vse94HwRQ/PPtUjw/nxxjBMxU6XfNUitWYFrd1EeIxe/Q89MFOiC45+b1DR
         uNgUwPJQhXsLbAp3gRepSa4a4Egf3RarblRUXJMgusuDX+yRLuRHfe62xGsWlqYx60/M
         BITTnsA2+qf4atBczqkqk+vRutCDnjo1HWyWjob5QYAZSWsXSWsLfuFkXFlzzzMOcUmv
         rO3xjaKUBeW0N4Z3RBbjEdnlfYX8VPNX0zmmHkptBvRDhO6y9/WisR33VmVqunp3gH65
         622g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798209774; x=1798814574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=VN0kH19gTwPpSrCcweyU/VY3vu3lp2zpT4UNyKeUxkVQW7eSLCDlktjwAXOboRaIXc
         TUdKMlUqEu27Z3vucyJdKYEdZkyI9HgDI+mBjv1exwPesF3Y4K/I0fHDPsbmq9wh08nI
         V4m4A/xI4n+ysrd9WvPyEaNu6cXvqHeKF0I/T5pFmzEbmd5EGrJYLCLd9F89LShzZgdr
         Cnaq06jm9IPF1R4+hilAvzyUpK4FjcCtB6HWI2KWuy0uKO7xNIj25LQwphfGiwdkJ5V1
         so90TIhmmRGjioj6UJc4zsckQBb5ISBWy+BriCV44xWZozebRAjGP/DXXi+5v6A8nuKy
         lgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209774; x=1798814574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=DM2CpWWj2xpbHpUAu6LRezgv9J6uD0Pb1pNWjxRiLMJuGq702MJleDq7/L5xpIlTSg
         m9RqAhhBtFmCXe8QyzEALZyMgBtfZuWfL5ipvUg7nbfjiZTU2tMtJoQr3aHUIAYuc4AE
         QFzoHjHZWGC/fzEYjsQMSEOZDrpONlzrxvOzMiWeOkTiV6iZIX6K/vRLtmFcd/lNr0Ch
         fxbP5//VoMXAv3HN9f1murnP0Ui1NHCMwFWRHXTVJh3+eHnmjMB8ucpDI2KjfaBdW3iK
         ToNeByVt9tQqnApJ6TOPaxgpeK1H6eIY1ufSY4Zzlts2qT4i4jXoBQKEzHlfomIekTHW
         nJyQ==
X-Forwarded-Encrypted: i=1; AL+hErHAicBWZWSRZ4cyrKZX6bWcMI+mbjWbOflVBvKRN9hj8JywNXPmhqOmq/YGnh+jr8stIfcECaJTnTtK@vger.kernel.org
X-Gm-Message-State: AB4q+uGkpfsBo5/JVZgts6fdvtEvr6XFJaQfd+aJYrTzof9UIq58COjq
	z4b5L/qbQiJSuu2/5KV1B/cWTfAaV9mRWb6NK1pP1qtR8mJkmFmqGmGKcPXQGRjXNC92a8e9Wey
	85ttNgP3QPk2/BaJA8qKuayJLYbpcUxWGlavnqxlbk5p1Uk74z5qPN+eLxpm/R8uyP4M7D7PMBL
	FYQtNRDI6fy/UEN96/ai6PSXNdfail2qVqnfGlArI=
X-Gm-Gg: AZFdTZeEz+HaYCcm/7ElseJpyJ5aQaGrdXJAW3GD4MSpD27sN/tpoQdEKBCp23OAmqU
	NEA1K3OD5Cs0CsaRBCX5MkPgR2H+8Uu1XszNPeiN3gto+X8blAX+8CutjeITQK8rwg4cs3Jvclr
	Ymtl+97cHS6uUos8mcEh8l/jq9jxBzAcj+kUsUeSVQYo482AmS4AgD60XvMWL0qQAxJw==
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr21426066eec.22.1798209773808;
        Fri, 25 Dec 2026 06:42:53 -0800 (PST)
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38b1fc8a16emr21426029eec.22.1798209773314; Fri, 25 Dec 2026
 06:42:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
 <20261225-sweet-therapeutic-dove-2edac7@quoll> <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
In-Reply-To: <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 22:42:41 +0800
X-Gm-Features: Aa3M54oh6F50X8Qy_voS8PRJg07ZXQHY415nTyaXCBnx3gbjc6jG2qgJ9VPLrnw
Message-ID: <CABEgwVNGHVHhXpj-23ia6pE+613EsoP7duiFp3dOpok_yoOwLQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX/Pi7tsMVZwC7
 kjDUpLkydAmDPR2OX/ykBvTHPiZsfUkpqqV4TW9avO5BNIXaMlRMGu6Pf0ltdd37PApXk3djyrN
 cOMaf1vNPtAHxOdsctKCBghFmddcfsY=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e80ee cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=bFpduCsOeZ74tSISwroA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: AwIsxf8rjoe_AvvYhrlxaQTJZubAjXyt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfXzcwmBOuo6OSw
 5zJCbR13CJw+B8MoSrgKuaESWqm1GsLkBOugYi6Jw7jmTcaRTyHIhOzLcEOZ7Fo9ZyqA6eqrX/v
 ePZ8wzHY05w9p2ekQBQpfReV1RAO2djYGoohMwwDWBBGTsFba2zmf/Op5DJX9oO8MifasQ/YrRB
 6aaCkw3KUQrE+16c6fGjTlUS/GP6NH2i9I5mQatEuttz+paDWLmLXFH2EURBeVkOdLxFYJo+rwR
 XTYyL6/smtae6Gy9v7MCK7St5+JsKP6JotfSSheUexjLd9lf3eVsUoptHEM5bi0lO1C9AGu5ujb
 o3n/V3m0O9YPRyQQhLXGx43MhTzXJZI+teXO8G3HQ2hOOf5OKh9wwjfybu5okHLiN07TP06jqOM
 kLquiXvxfZBMdaBB30DDCQ6IBn4ny3p6wq9ZZyLuwCitSVpAkrdWbvqMMbaWgJ9fRkMWXZ/EQ76
 F9sz89r4ObFGN/UviMg==
X-Proofpoint-ORIG-GUID: AwIsxf8rjoe_AvvYhrlxaQTJZubAjXyt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250058

Hi Krzysztof,

You are right, and I apologize for not addressing this earlier.
I misread the review comment as flagging missing regulator entries,
rather than asking for a hardware explanation in the description.

The QCA6595 is an M.2 Key-E module that draws power from the M.2 Key-E
connector and contains all necessary voltage regulators on-board. No
host-controlled regulators or enable GPIOs are involved.

The description in v6 has been updated to reflect this:

    "The module draws power from the M.2 Key-E connector and contains
    all necessary voltage regulators on-board, requiring no regulator
    supplies or enable GPIOs in the Device Tree."

Sorry for the noise across multiple versions.


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 25/12/2026 09:22, Krzysztof Kozlowski wrote:
> > On Fri, Dec 25, 2026 at 10:09:39AM +0800, Junlin Zhang wrote:
> >> Add device tree binding documentation for the Qualcomm QCA6595
> >> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> >> controller in M.2 Key-E form factor. When the PCIe device
> >> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
> >> automatically creates a serdev child node; no regulator supplies
> >> or enable GPIOs are needed in the Device Tree.
> >
> > Why? Device takes power from thin air?
>
> Not mentioning that you GOT already this comment from Sashiko at v2.
> Again at v3, then v4 and v5.
>
> So you will get it now, next time at v6, v7 and every version you send,
> if you keep sending the same.
>
> Best regards,
> Krzysztof
