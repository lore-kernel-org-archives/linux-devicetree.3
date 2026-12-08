Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728925;
	b=X7KmF5WZxGShyQ6hTxk0MZGzgqQqA7Xk3USoo28JPK3VvXVTb9mVuHLwOx9WipD3hliN
	 Nd5nHwihbxUJF675y67Pt3vM8OQA9rtyALP9R/3D4qcifLKzAFervMgcXtywOYO5zRLr2
	 LrRGCcoHHBRgEEIB+P+URiH/cXmmmfWvOEOl1oKVx70BTMc5nKmtkNhMEAax2QtqvHYTg
	 eMJ7xRvn9WZICamnL0EMsqGx75pGFdUw7a6aur5p74OtTzA4Ev3MFCjW+HVPwNnoXiEgk
	 3OKeVVlVOFwzMvakQ8ChuiLPyRdrvvlfZpx8xW+v42h/ifVvl8iPs7fMqCflWF2vl3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
	b=TigB+9UGC3j1FMs0aH+7CY2/4vxywl+zi/pOZSffQ9Dx8k49bOgaxXx5QrfLW1+ZJC5z
	 FLHAsl9gAkqhRHZfjM1DMjtb90TJ0wjZ9auL3ZKT8w5Tnv11BwhIwUrDY7vjLPbrCMK7v
	 LOIi/po9e3m7AZ8GjPLvW7c5B/Mz7vYVKYhsEF33NShn1w/4nwYIHXjSmkScMP8sRvnQX
	 ibWM5Bqn/ofOqVooGHo+/BHyVxX5+qxgcH+AvPpFYIYW/JeMgmOwS3nOAKvXYm/2PwdyV
	 oLqCBzfB1PGoxnFE8iSa+w7EgBh1JV2ZybMlFBjj81SNtmgy3UX6JCNC6Af93yvQ9SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3786C606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3786C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQ9v1432557
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=; b=DJuAh4WqRFeFj19W
	uaB2VG4SlSUOnuKHHr+MzNUYtL+TQCLAixYQACnkJO7hl80JHsRS6Qc0oEGUTW/4
	Y/00BiZRMnSoeMSM5ROjia05DUhrHWQfuGjYrdpc5ROiO9X2J35yQnRpOv72jmco
	KrX39EdiKw5PK5/5zouwKdZjtcBtnidN3yOkRCUI1vNWJk2g7InAcVTCutHMF6zb
	1eCSBkAoIEnSB9yVI0U7eiorenqpYAJ8w0otUteFO32gJSCIrLKbEciwJwxPIc4f
	qUFOB6PJTXa2zrnmSGrLT0qGmE7lE4wbBz0Agbgu4fd5U0+IvtXsbTag6+4ZdPQP
	jzNbDA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8tyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:22:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639f5so704527885a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728923; cv=none;
        d=google.com; s=arc-20260327;
        b=XEwaT1mGQuv78snXefVJb+88jWZU49d0c2BsZN8HgiJCVYjmk99AHV5QHye0QK1NjK
         Hc8STbYt6CUWHUONx8guFbLOiRfCyYUhjKn+0r4GQhX9XLPszwK2gAyGoRbjcFrDGXFb
         OApr8WhR88AcEcrrSl1jTyzLq6atZ5vhpJWOkMl46H0NbW7fZEqDPTDU848Xz6rmNYWs
         Kf6pphM2Bdz0oSarRaJ9kNOIsnqzzOk1HHgUePzZsS0lQsTahQu6BARh+FvlJB6XmPi7
         SsIFPjP89PpCVVJ52Vco2eZMWnl+cvrIhNHMUR3iVWDWkQ+Ff6WXntvd97O/XktOP0MZ
         tzjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        fh=5KrYE5TDLrSNNaN/yqpzqer7gCuGXpdPaR+Rua76hW8=;
        b=a1SBw8+T1fQ+Vl1idlmOWnuWtmaD3b55lSiew7w9RbInAxPUW/ZTF2NbCavpTtMTjv
         01pZceVB7ZyhYWxWG6JRrCEUdkOvDMMRn9hbsYsglxqc/0LsmjzXABALrfq/SOxqT1ko
         nMV31FT6ZctJPy0lFjF2owGHX1LA7InKW6mTBRIEXzHXj1GwpCvjIYQsBhRixA2gIBX5
         ZsI434+LPCcAPbyIiC+pjxMY/RiWymqyepjCJTU/lWm1+UUTitZ+1GQujTYHCVgNrffd
         V52h/fs2knT9vNLw7yDzyS8cfBuXT78t5l2E6kuxVfh5C3gbSrrPdWWlVHPO0UbSuity
         jupQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728923; x=1797333723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=Y23t1hperoU8skDuJovDuDxAwYqjZ2y2xF92+ZSng8IYdIlGr7ajstTLSjHWSCwqM+
         XWp8LHZ1xn4hoRr+ehC9dfyRAQeN9EFtZN1qYgseTC/T8She8O4/VXfdyqcX0mqDehwo
         uYPCCewlhJOnfiBWBoEQCOgoAdSj/9B08TxuiayB9gu6b1+AC2K71eD1JhWRTtjbPE2O
         QgjRtoJVgfE7GOy2gxBIKf5K/OiX6tKeozJd2lq3UlN6WW/3INoaqWqcv2woExjcs3Sp
         E0Q+zWy3YSdrPhbdx1NFG8L6J1edwDkERP0TxhOzt6zVmWAY8PzshdsWBNpafii89VNz
         /+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728923; x=1797333723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=qx9ol8bI+FjoD9Shh/9wNDptODaEPDm2/clzpVI8TWhN/fI77L7yM3UKWDbbp1s6Hb
         dIEPfMQhzP9gBvXCH1592tAEFyRXzPH1EO4j8HdgDHUydrg80d6ynwqiq+WTdxrqFXW8
         108gnVkbIE3PavOeSiddEyH8DB5A9ZP0UeaEEkI0NbNh5XR064W5fVcQSSNfaRcA0mgR
         fFbMF7ndMBTcoeS3fdwnO0W3cJn23QIWCm6VQ74PYyuvg0+elZoqMxR5j3/KKMnx1RjU
         Kdla6C3RpctD8UNqQKs6dbznV9G2Zt+A2EQt0u1nzvfC5KXRul7Vc8yWgi6uZlRJLm6s
         DTaw==
X-Forwarded-Encrypted: i=1; AL+hErHJXquMdmzhI6h+41Gazj+oT99sWb33cyJpSMMykHYDX+QRP+IWwZNPJNLqSdB2S0FaHfwyYsBd+QEr@vger.kernel.org
X-Gm-Message-State: APuU4Z/kBX4wPeXJrvUk94zEy0JBz5XnepQiNENtUgk+t2wyMmj6kbF1
	9lc7OF63kRFlQEHBrc9Wokri9ikoD1r68/vaVjAV3LKAF84f70wXrUaRV6BbcSTsl6yDOpgI+90
	vQVsqLT/xAZI4k3Zi+IUljSd0G2lXAQxuRK51QnVT1o0NoCxbD3cxIZ94u8HsQkpS/aIPFuQ9KY
	R5mvpdIxsQkVXvVNyIYEo/GiZZAzmQsNR3EKAHGBg=
X-Gm-Gg: AZFdTZc4FTx0oY1K4kI8p8ot6iu45tgtQ+gjMh7oSNsvJh8pulAiIMGIAkZIaZ8ahmi
	0zeXFkaIPUtnPRa4rit2NDyYd6ZtfngvQ/tQnwGUwQtopVtNnBWOp/aUx9+Sc0WF9oVEmfMUyss
	UAXgngLqV48XGi12ZxW542N3Px2VkOx03Z9Lv1tXVBism7vbBCZ7sUhQJZH572OvHFD95gzYU2m
	FFtfNYDJDGkk2AWq3QaLeM8IrcF8DFuieunzsMVtGJLCt83I3AIWBlRT7eLuOshIjXGaWTGRRM=
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id af79cd13be357-94a82e07acdmr2207666085a.49.1796728923309;
        Tue, 08 Dec 2026 03:22:03 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id
 af79cd13be357-94a82e07acdmr2207662385a.49.1796728922828; Tue, 08 Dec 2026
 03:22:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn> <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:21:51 +0100
X-Gm-Features: Aa3M54rvxPU0V2Eciw39cYh59R3CE5shzPDbPKrieUdx4XFORRWR3lXEtpi__8U
Message-ID: <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        linux-bluetooth@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX+48UV3SQiUet
 lieJfMD63P0z1IucXn5SU50CFsd/wFi/Iz9qh5r0a/OWLvC0LuIuS/uY2EN4k9RyMo4CpKJoQqP
 kTsU4fqMhXAcJ4oNzEVPP5phWTlKGTE=
X-Proofpoint-GUID: ikI1pmq8WvlCH-eVx3nIfN_Dye-Qhoni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX8AA4js1D4Smg
 MoEjINXIoZTnH0eKxgSJ2NIvdrpt4oxcvPdXJGD1+D4J799CYK2INAZOAnPBSFGu3ISY2ca6Z7Z
 FVoSDUe7LwOUgj1K7Z0C9mqBiHpCaTNNKrvPSyjnJoJcPSzoo5spycuK+C/uh1iR9GA9+picYBO
 OuAbNcTEV/1sSSispMnaVAsxfYQ1lUX1IZXlP3O2R25+TjzAnzupdD/p5qy14YF5j0Md2Cilbpk
 VjgXvRBY+HexVKbzVixNXslwjD7wzaJBb1z/aIFkkbnhEa1Y1iPfp7k+Vea1tTtu3MrlQeZ7Hu8
 ApdkezJijUl72fkekC/WdEh71XN0xNL/dpaC5HzuCoZnUk+Prc/Y+e0uRMqGuZKxTdvY8ao8qtG
 Enp7yepYd4vwJK3lfqmy2/V+sALkfe8xwJoeLFaK9aQ5iIPyv8r50B8AUq3eKnvOm7B9k+4xuKp
 qBvRQurMxnqwpmZzPZw==
X-Proofpoint-ORIG-GUID: ikI1pmq8WvlCH-eVx3nIfN_Dye-Qhoni
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e85c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=GikSApBjVG7r1zl_aAEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Hi Qianhu,

On Sat, Dec 5, 2026 at 2:59=E2=80=AFAM Qianhui Xu <xiaqinghuan@mail.ustc.ed=
u.cn> wrote:
>
> WCN7861 is a UART-attached controller that uses the same setup and
> firmware download sequence as the WCN7850.  It ships its own firmware
> images and PMU rails, so boards describe it with a dedicated compatible;
> without a match entry the serdev driver never probes and the controller
> stays unconfigured.
>
> Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
> firmware-name property in the device tree, which boards already provide,
> so no new soc_type is required here.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/bluetooth/hci_qca.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index 158f294c18902..2482d9026bc4e 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_m=
atch[] =3D {
>         { .compatible =3D "qcom,wcn6750-bt", .data =3D &qca_soc_data_wcn6=
750},
>         { .compatible =3D "qcom,wcn6855-bt", .data =3D &qca_soc_data_wcn6=
855},
>         { .compatible =3D "qcom,wcn7850-bt", .data =3D &qca_soc_data_wcn7=
850},
> +       { .compatible =3D "qcom,wcn7861-bt", .data =3D &qca_soc_data_wcn7=
850},

Is there a reason not to use "qcom,wcn7850-bt" as fallback compatible?

>         { /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
> --
> 2.53.0
>
>
