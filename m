Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114197;
	b=M2Y5CuXLTZalp8uE8jIJOoyGdV+xnrAYeus42nHxu4QgTuyR1Jqa0tM/1PZEiDaL7AFN
	 E7fhehY6f8bUFtak0qZ/6xNAzbr741fFFzQIX4UYbyMokBexfiFrVu8nVhDbP3lkvgUb0
	 cvoSIrKVUMc18vHZPV7dxZhpgtGRuy7PR+8qxJLxMaF14BLP0o6C30fOwEGbJdSkV1nH5
	 kldONOC2nIBszaR4cFT/1Ab82KplYhr7kjhxOg6fpmQ4SORy55Rf6BAuYuNthOjO5ayoX
	 E+HRJRRMBisxb0FQO4PRpI3mDgw+DKO/cgyGIZQfSN5fvOJ91DgQCImOsAskTaqVWnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
	b=4gkGJFcJph/63VQiKj5dcvcaX6KwVSgCW5aP/lQ8AffaYzDGXfVo0+48+AjVF6Taf3he
	 nfaZO9bnHBec7/B+u3D/5GchTGapYRvyWfu1V9rwKKRAGwB00jZXEx+IbrM1VRWXf5fJs
	 OL+MhTB6xW2gCQW2meLqzqPPS/TXQjKdLNbPmgstAWNANMReXjOZaKJkTKQ9VHj0RZYuZ
	 ksPI04xgbPXxZEfPOi+F/4grZtSWDIRtEbmsV/PlBjHa51MZFGySW5nid+1gyp3TR/dOV
	 ZRTo8yMKPyWf2RNGjiL+kPVtlIKnjYtNHWGTqKnwkSV+6+w7XYqPAtbUm5cAI6zvScg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B149606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B149606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LOZ63573206
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 08:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng02bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:36:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so10510100a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=bbCvpm5giE7JlC8cdUgFK2haYm5jtzo98pa3IVO9X+WgnWHPyFJUNn4Agwe1g5CvEE
         u5i1AFjmGdM8Hw0USLfOoYEzQRM7W2EDTzioGPoZHkhcLRacJ09Bo4+tP4itC8LgGoBE
         QbVNuer+KzzgGXzGMKQiXrFywvWDGocwXzFAv7DnntMshJXH/Ms2seCW2epVkvO+ksZi
         ZoMIZ4rrZbYoXNuEeGc1KoulJk/9yxUoICm1EKg1EhIRe09kTYFl6XJZmLGOq8tTRGya
         eh6GxIrYotRk+3kRuo7X4DEjhG921HRmEOR+OamW4k9t3k0PYWxm9hFO8TLfzhR9QcIJ
         2+tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=jnhAXx8cXERS8tpO/S6B+U9LO9SvSyKhCOLn3jm2dIc=;
        b=P5Q58WnmdZDKq4VRiEOkH/AhlHWbHSxVoZdKol/+72vB+Rp4AqfYS9PnN7ylCGGNpX
         xf3mwZD15B/YNiL8EchwbfodIaZgGC/0xdDG4gYII3XO5xAVL5Rph4U/LYQZdrN8P88X
         1i5kWXwVihE7FPtmNrAH4ZXM0Eo9jbFxDXwI62z3011oPcSHDnmd1K1op81piV1YvkVD
         28f4Fq9W59lmogYz7FCZuxyWKVMS0qqctrlD26TUpTH5zv7itqEPk7NlHMAfQpdbq3gz
         DHZgukrwz/BTFwq/HFaKOHFDOWf3kiZvPC6/g8sTfZ8w4owRzQabnb5zlpKp0FSG5FFK
         vbJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=iWXAJMcQ5HLyfrLnK1jYErTJc+CB59QTSDfTJcpgvgF+sRGUxb7POgztfRKmPMuNzp
         HcpHgKmVvSOXEe9IXDAL4Y9nigia0h7e+vk4IaWMkH0ZwDaR+cvZG6LO/CDr4q//vaL7
         0hgLZ5Z8+PnpXGP5jETaaYrTOfHvBT+7ZvgT0tWtz5jfB43l6TguqTekHIj9MMNJCDQV
         UVvRmj22lobRLDCV+xlZorKD3U3Yi2VvfFSzeO0fH9zXfdjPKXm1H2f7iP+Rk/hiPUtO
         0paIVBffp2yGkeb/812bK/v5Izfu5oXhYijtZsnhAhXcAidqeKD+SWrFmOT7jIuoGHZ7
         TVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=rLzzvSE7T1Vys1PY+ZmJhiZwesRLYn/vwVHqgBEdC/Sph6S8cmvS0T+wYntv7rmurS
         iCM+izeyEwAD+Fcabt810zzYyYxHQ2yqtnsXFXjSX75u1ZW2AakEJtN26Qqb2K/9ymSA
         zevPlyySdnjO6kd1oB6Py0c3/G9yFC+qWNy9M8wBjvvRxDyYAKcJojXMp9ywQ0zVt0zl
         MJ8DpfIu0iLIt1So/NyFv09XAMG5ONr4j9p9kG41x/dPec8a0HJDbBMhNHuaze9qA3/8
         OLE6jN42sSXr6rrpkk0D2jnACDzYcv8j4qG2TE5k6KWGl0SjKcANsIP/OFcKkH+JAcvc
         8RvQ==
X-Forwarded-Encrypted: i=1; AL+hErGUebvnFLBvjJj9SmhpMHsyRws8EeOdMK3Ga6FbatEcINVMii9ceeGKGrABkn7c8qHzlLNyc3hF5qRd@vger.kernel.org
X-Gm-Message-State: APuU4Z8rmQCqsece9GJAmNxLSuzJ6L9iLZtH1nhbx/QTlrgeiOAsUXnc
	4f62PxYCLxhU76qp+2+KUFhnm2DhZMYqbJN5/EQVPn0UPV5kWHcZmmgHn0w3zx/SR5e0fFzEfrb
	0C/AYIx0j6E21hY9b8sYNuMIS0uEYv8g5KNp9g8Lxpkj1Gue+/zRVUAFc5nW/eVPakcboT1mR9c
	0lEk7R19MAAdej7C2u8WmmVS/lhz4Kn2rQm4y2FuI=
X-Gm-Gg: AZFdTZeOtjGfZ8NEFBvPwn5/6AM86C18UQdusDWMZ3FG0K72FN0a8PwUay6ZmBmIZND
	JVouwzGbH2YAB9L/jbvV4JnnMDTSsa70Ei7RjuoMbougviJLWPFNryapknqc5F2qH6tg11x5krp
	nZcMvB3woAgIFWm2POn00K53sMUTXiZ7PrvWDB4cD2I2JJ8nEigjFphrNnag==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257130a91.15.1796114195779;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Xh73urvAURT0ff8GcioJ2jYEHL790CQ_
X-Proofpoint-GUID: Xh73urvAURT0ff8GcioJ2jYEHL790CQ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX6rzHMlWt22YF
 okQh8djTQU2WBkuhhc/1Kq+DU0sWXghLx2ahyMAradUJDrG2W4rNJqD/w9XyMJI6wOIIGOCzenT
 xTlERVujq/rowrL7hC173IDn57YLV/hU7ehrgeklcqN2vSO/wIhbslSv5bOT6esytdWl6mmkcCT
 k7U5yOyfzJK6nVOr5hRK09OTdxzdTnlgIGUurZYnI5JuS0xqxkaCIAQEhM+UWfqvrUem9aPuj4B
 sPeYnNGOyGDiQ3kP7LLHT/OSsZcZBk4mjsVNQnZjISFdXEiz5UcvXiTuBjld8B/nJzEIgpiv3SJ
 9pGlN/qe/IGnNJ/vH6cKlSeNI7EnZsx+R05RFk9YWorTrvKrjlttPfyV99cA1MMdfJY8GdPIoYb
 /WWp/BX01BE9aA+ihxzj1+H1HCOrd6/VGpG7STiMjMV3bQazv1IJ27VBZX9F5z49Zxmn6X0XHQU
 BZVmjMZv0mq3NuwXngA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX1VOitl/jOsP6
 7aq4LkRhH6vJ0ysvh/GcCz53GNYBFWQwiGqRrLUwUbnJC+wXQZd/SaDVkMc5K4PZ/M6yK8yXUZ1
 y0bo/PQ9c2Lot/iEyx/vuCloGPiLcZs=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e8714 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Thu, Nov 26, 2026 at 7:09=E2=80=AFPM Stefan D=C3=B6singer
<stefandoesinger@gmail.com> wrote:
>
> Hi Ulf,
>
> Thanks for the review!
>
> Am Donnerstag, 26. November 2026, 15:26:20 Ostafrikanische Zeit schrieb U=
lf
> Hansson:
> > This doesn't belong in this particular driver, but rather in the genpd
> > core. In fact, we have a proposed patch [1] that is being discussed;
> > but the bigger question is if we need genpd provider drivers to be
> > removable at all.
> >
> > What is your use case for this?
>
> It's extrapolated from the clock system maintainer's request to keep clk
> drivers buildable as modules. The pmdomain is even less critical than clk=
 and
> can easily be unloaded and reloaded, even though I don't see much practic=
al
> application.
>
> I see the following options, in order of preference:
>
> 1) Simply remove the device_link_add() call from the driver and add a lin=
e to
> the patch description that this is deliberate to maybe shut up Sashiko.
>

I suggest to start with that and consider a fix/improvement on top.

> 2) Set .suppress_bind_attrs =3D true and make the option bool.
>
> Note that the MFD parent is tristate and unbindable, but that should be o=
k as
> the pmdomain consumers target its own node.
>
> .suppress_bind_attrs =3D true combined with tristate isn't going to help.=
 Unlike
> the phy subsystem, pmdomain doesn't hold a reference to the driver, so yo=
u can
> rmmod the pmdomain driver while there are active consumers.

Yeah, we need to manage module_init/exit as well, to prevent the
module from being unloaded.

On the other hand, if there really is a use case for this, perhaps we
should accept the patch that is for discussion [1]. If you think it
makes sense, please reply to that patch.

Kind regards
Uffe

[1]
https://lore.kernel.org/all/20261112-01-pm-device-link-v1-1-8932e0862378@ke=
rnel.org/
