Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797972369;
	b=BhAm7k7EkMJGQljksnsec0oy1N6Us0ZdZM0YlgT8bYyGekTDDGG/5FluKzloX8HxDRHV
	 +eb4oRnX5mjcY+BFy63Nlnr3fVM/jMVRC3LrJbVDx1gjXMczFwedKiXXBmd3Yegf8ySe/
	 vkUb+amJmJ5J56Xz8ZJZeQm+pjCojBcU/fDOorbT96RuV26WZtdLlqofA3vpLpm+7BwmX
	 hzZ211+3eoYAyGX+WWUd/e6cHL0+VuiMVIHS7Ns7WfabUi7hjkEMvUbvosnK83K51UKmK
	 kgOcfBig49LyolU8egaufvp3/XNvMzh71KPNeVbMROyqxTcnyVr96Df2D3kYhQpEenw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=F+taJ79B+5YHMhLn64WlVIDJ7BKf0fMWa7hA95XMZxaa9MYfdyru8Yz6ylHoxLvNwama
	 jn4b0zCmypy7AfgwLtsLSDB74EBq4d4KkqXt0M5fa1SytLNQZ3LQGdv0GmBv7msBhKKEY
	 nS8iJNuCq5vmXRoquBeCLIdWk7CoRiGvpvNYBdxyArMTSGTSX6eiHIU85ns9XTONZ8HlA
	 GzGRpjcj7uKWxTIERVCueDWCwfwhbvT/EXnkUZx80epEUCC/xeCDcUf1ryNbZs6a8KyCk
	 MXjVA7XJ7FpUiNdhGLmsnI/dZpYpESqAeOnqbfyfC9lAeIGMH8aw6UJ8zez2AFQW+kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DD0606A33E
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DD0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZuBO3512987
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr309xr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so228743085a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=OFvnDfhfPSrAjPzJTSHVqCawiCKTQfgfYLLd1RVSeJI7CXQ/gUyCboOqDo0CaZ0J5+
         Xl77ukqABzvzoQM455xLTu+2Poky6ncp7EEoA6TPCBP2myTatccYYv3ghLJcGHjEi+Z7
         HKYvAJ8ZHllKc1bf0UQYXNcDG+BWMQtZD4UUPuyB1etFR7IgKBwpOKdrppOFEZ+wKJ9W
         /lX4WABNTbEv0naYlR/n9vyYvvmpBJmSFRnCs7NufhQCgwU7/g6uQr2E/mkN3xK6gka0
         d+XzCyRt1dFf0hG/ajukaOqe9a9Z9KK4HzAs0ls4doEmebtyslSqiiOuBij7HJ0rNknl
         Vesw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=DYyYgGOcBwwry3Ft8ZB+gG8dbF24B1N+ubx+VoJ+Rb0=;
        b=U6nfNCWAkJXOZWhbDOqKRjKx8z9wAe+PzCVNUgJCdQFgOUBvyGZ5NgOzaYa7oNHjIZ
         Esd0cuhwdZaCkPFHOVrDR/bPimKFYmC3n+NxPcdUsouJHHBfWyBIf0t8Rm1M/C5+o/dH
         TAQzTKJa7Be7UZssja9hbslPNxsn/3pah06Eeu4xSpn6jEJNSI26G8bkE1DX/Ms2oG+C
         0gMb3H7m2G3X4GY/4YLgy5PkcJt7KqH1QFU157HoVuv+pB2o8ti3LalA/t2aqZtz1Rv1
         1at+xxGb2ZPsc/ISf+0mrbsBIqRvdjv0nUdpbSCj3p+QyP6qlpWwNZw4gGGexEpAxsTl
         6OEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=uEj0ugXfkCsDPx/9ApZuWxWa9Wa6emmo73wFfAjsbo66DTZF5yK/HpjvX1tGrp7X5h
         ppdwRMz9/Wn4aMLwbCtkqY45iaNlR1uf9pqdDHk22ZlufEjrXPTXVJ0sWaiqeMGweNFy
         +/w8c1lvkeJkUUXmZMuMp/F3YDjNo6sL54dDDOMwYtabte9HYjkYhbsnrUIYDZN8M9Qy
         gbxMHID2SH/ZDLDZxy/VZ0WbqaaXKYan16V1z4NGOX/hgaO7QQZnRag6Bp6MEhQQVaGC
         VN9F9AmwRkY2SboNQ/scEAFYyzPhtZuT6H3UFYIgDt6+fh0pbOxmog29QUGn/vc2Dmy+
         ov5g==
X-Forwarded-Encrypted: i=1; AL+hErHp6y1AKaZzQvrHRmkFdbt6EqzohhDQMlwKQeE/g4Mm9l10PTpH0cK1wm1k8iNYIpbUUGgFSNvQesQb@vger.kernel.org
X-Gm-Message-State: AB4q+uFmY1IdaagcrOkFPpCfZ078HUyqvGyHpqlqVQ6GiaJxYIwcEggE
	kBMk6n7i35Lm/txKeV+Jw1f71i8XL2pRuwxO5AVboo9klF1DhFRQF+BOT1ZdeKwGDmWTzzs1vwd
	OVNAf+roi7fNJb5a5cZDLwhL9aEQopbFIs2deQPRZszp5ZZblgsGAwnAP7koveUVvHVRtbZV1OC
	e/n6sJU94i+2BaOTrv/yVuZkzSTRRiO+lov/qyjak=
X-Gm-Gg: AZFdTZf6xvn4+kDLJ4fKMsoXn793FYX13Tk92VKaFG6JuoNw/OuDFtbzM1iIRbRdBvP
	E2KDFGe8XCwGpp7Vp/R+frFxPbQKXvHuo+CcCRbsvCAd1j3VZi2TYbg53DqY3YU71s5pfPPPlpf
	ZT3HTeDsOUdMoG9tqDVG1zAMp+7QL/Pf0VfYCNR0/j3zUPH8ltGqrTexonzuhYE8s473DrxIIrf
	2SF8JZU9hIA0p0PmkJPem70EvkzL7g4qCGAtLu/+vbHmToE0xC11RJgRX/p0/Rg8VaO7/2SXpUX
	UANFeWLjGJrRQS0YmazA0snzNAmwAfonmjm1Ef8=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617200785a.38.1797972367333;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 5eo23gksjJ-suIRinwSAwK5J8wCIaxiB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX7/7QoOGVZGGH
 M3ddvSbrIERIpFSqw/8RJ84YjfYaHJgknggos4ON4GP1RbEYkzePdjGkEMAd9uOZqjH9Fic/y1N
 fDXoMvFgV03uatrm4RKvj2nEYMc9aYk=
X-Proofpoint-GUID: 5eo23gksjJ-suIRinwSAwK5J8wCIaxiB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfXw/1XQV3LDRC0
 /71ihxMEOrzhV4kCittlU9Uin5KrU2Ig25nZuZ6sp1aCaF7KayZwU6VDMxF/ho0iJsl6ebrXs6i
 moUmp0HQSBrYWnR17+11hFAsEbE/UhiEeffydWjksY6hKSXmyeZhSrxgkYO90mGwl+mXCxfzPg/
 +LOzA6prAdHeGCA/uA/xUwoTJCTAHtcIkkguLz2qv44x+RiJcShTefuDXyv7M0QzgRtlAGpD+YQ
 gNWNyD41oUu+sULolr0FPPqbgrl+WaIUxt7r1LwhvKF5yBZKr/WB43Q1LzfptWoPqPZW7WwaVjA
 jheQ/FlJWymaYH15A0QIFgcnuAW7Dns8ZkSvsqPHvjaE9o3OEb5D1LpU3lOa37oQAKVQ+6Zjf4P
 FqvQkJ5tVSGM2ffCozcbNr985jXgZ34L5Xv+SJo0EdzyDkvCpzC8o7uUuZE/Af9MSAWltqrZCNA
 TZacOY80MVV1Aj4h5cw==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
