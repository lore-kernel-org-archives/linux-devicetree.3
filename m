Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517535;
	b=dDVjQGjJGJ8oc+8fKRd8QRr58LcON+2dYMFlxK8s+67393zIeUqYjpON29bW6eEaR9Rp
	 aE70+9sGZizgTtLgHRSyeN0G+9GfuYYF7SBDRNPyBrenrliE/c/L6svvsZJympB0jNJ/o
	 044irWdp0WMjvIk12Iw7Mu4agns9C7fOX9trvQMzLW27B2x7GKShshHAOsVURT65mREWE
	 nuaikCULzIbyadZEtfepsBqrXToQHI9whKQmtKDh0QWs3ncRrjeWiz6JGOlT3KGT6Z0nd
	 t+BniGJU6XYJ07q3nXd5+UCxfjQj4mOPHG2LqAZjrGT2FFOHeMAhB2XPr5AxMq3A/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
	b=Ruj7unnCIVdT5wKy54ydXPklXI8SdsOptx7G2kCCCNrdw5uPuOiPe3uA9cBJ9MLMUYyl
	 Pz6PsHIWOOe2L2Vi+MyMdiUfHi2bbVjw6P3GLp8ts63Oy6x3G+PCbhBOQG/94G3VRyur6
	 YRM4/CTEB66VDYLKyCwjnCqE1Dcq3bFLmUBGnkEpvzL0V+q0CgXq1cyTtBcXOcMpqoPqW
	 TlucELfNAB6NR3kXF3OrgZIxBD/BwBnzoAhFMS6ZV1XDGkpT4ua8b7cqX391JwEumJXMh
	 NVmi68/dZf/YMjrlRdS6TET+qUQCxMPYQpCG+zvDjJnG6t/hVUDfxlx6z/E+NMo3oTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98530606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98530606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQgQR3463655
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lQRSP/I+AhdywIb6BE7+X8jc
	eGN9Du8hTQmyPviiT/U=; b=Hvk16mmquqBmUoNA2r5T0RtJMBJ/FlRWxG81NJVH
	VMgzmuipfJjA23Vp91PYxkipIl1ePQJGLNQKDpZh9EEbfdms4OnIRuIZoBPdtLCU
	zimYAQ2LJA+j/1Nj0V9qtd+PTrnBBIVPXzipPSs1qM6FfnUqzZ+kj9lMZXtU38Vk
	BIc0J03tNZhbDTLuUQLdxRsoThmdH6Z+ps0cFQFvQ1dtBZijWl5KM7eMZBV4ssiw
	Qo6VpGIhTCeMxlWCPiDBKjWVSp+Pbwo+rjs7ZK4e2DDNQej1x3n4B8FAy3tCXVoa
	3EAEytBPSQtEuQxooJ/UeN5H/968wZ/g6/WAk71x2WVtRw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjgrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc36b97a77so87425137.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517533; x=1798122333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=gfxI1nCCxcPA2CdfS5OkqHjYpMMVIERxXrTNf89RktXKhYvPxJNO70zo7dAV14CtrI
         Wyvoix6WuA98o0pk31gkmm6fkh5dP/lYGTN6PRTEEw7sDM1z3mDc3SMWpSt2M0ZtcstS
         Bo3ags+v0jw5NmEl5NZhxTSe0EHAatsj31QG7bTb+0IwC0XSAsPBbG+qJK2PCGtDrwRH
         ONivxTd+QsPgwAO8dCNJFSwegZa+kh+RH49Q672po4SEh4ydMCHE37c23Zl7YYieAZFE
         TtgBT3BznU5OCdmf1S/Sp7wQoUE8zBBGmNpX8R+1TZjMKLHOSN2lI3wVu9TAZtseKQSb
         5Lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517533; x=1798122333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=xVfVciH0ZX9N0gDH/fwPW+ZxL9I6+qwjkg8hprSXrWwjMxKCmTQtIWlXoHd0e72DX7
         6V9qetGkT+wCp77D3EkQUzfkR7nOxlK5IobNgTXQxZUFzXU3sE6Gqhkclxwk4hsbZb9i
         kSzexQJI5UrmMne83sKVYkpHX0tQX9CC57IHuMtzohv7236MqQBevm+/7sJUSGZRKBQT
         0fZN6Jw0bnjSdgbwbM4e7gCp6NfrZoYaqyIb/GN2BPQIQiolKO6+Y3Lc2fn6c9KjA6bN
         FZ6NWdocM8coP4ZC4MG/DodS+J10ZQiVkuiq3y9Dee0myXDQ3eqrJnG5L9fpd9vPgQho
         nlnA==
X-Forwarded-Encrypted: i=1; AL+hErEf3X6c8TzmipBRr5bLClldIt4nNndd4DMX/xuQgVJ6Bzi7nGMkyrZS33HSolcAGfBV3uDBU+XKSE8W@vger.kernel.org
X-Gm-Message-State: AB4q+uE+lgizCDUUnKUHWsa26wH51eG9qJqXvylaC/bdtFn0iGdSX5iS
	AiksTD+JZTQU5AxnDtn5UNEEftBCoEqSmFjNouEPrQtgpgT1F22xOqU+13IfVQloZLQk3DWUiHG
	B6SbFmMJ13IHU3OX39YrJjjTrjwMQX5jrNKY/AXStVjPNJ8n4zfeBDJTOyKPGl55r
X-Gm-Gg: AZFdTZfWQe6oVXnSaSKnQgibvri5gMX+BpJMHEVNsk61bglGNyyBajlSvp0q3Apz18O
	rJzEzWjVehZCPiMUlf3QwymWEEXd1u5wMqo7s/5v5RX3bjtzrnWCjps+hzcDnipCvxI5g9w70+6
	CtrKCsGKnBn32xl41jO0ND97z2dv9lKdyFfxAYJiP+Euoj/C72AYnCbWywS8URproHECT6xSsgn
	Br3Jwty4Ttyiib0po9eg6Lzw8rpA9Q+BAX6njp2fF7vbUp1m4/9VIXOzQtzXbKjWVw8RnkvIz+A
	VIerlBE2cXquYISqka/XvFrQMiOveKHt9Tq3JPiZugtMkS7CJz2Poknjp2OITZGrLP9ls6Gj1Wm
	o+F/W7kqJx0neMLtx51lMGOA5tfPNNDmeyH3/s0zX4nQgJ/t7maqsNbtMhf1ZJg42vU55fp2Fqq
	73
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626509137.32.1797517532487;
        Thu, 17 Dec 2026 06:25:32 -0800 (PST)
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626446137.32.1797517531790;
        Thu, 17 Dec 2026 06:25:31 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm217028585e9.11.2026.12.17.06.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:25:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:25:29 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <wnpnf2d7kceyrenbt5xu2pl7bhqexa2hggtcvo2eljqtcmnve6@wqxn2v4wtbb6>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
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
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Proofpoint-GUID: 1PyuEHleGaLG5ZI5Q9KIvbuSxuZhrAhi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX+F10TYrYe2Ec
 6t5JS4k8bTMm532FPteMgdD0ZIVht2Tl2sdk9ih9ohPy0lF7GBDCBC4zl+jb7XRhS0dHzq7cZiv
 DRdACTcJ7qeQCyNhBva4G52u/+5te3LpO5SgNNBsoimswOEIfNfngerWrR8VY9PL5Af+uByh78B
 MJzhPQObFgmIGoUwRaTdzCtzFtASqjjHrNi6otMUx1XZ6FNwkWd1Q+98uQewtjb683MQ1uU+bj8
 pksRl1Qs42OipShCzimQSTvQKHsWKkstfoqgBc5pYiH8EGInUgebBcnL1F53KvkfW0Kr0aRz58P
 /6CfbtA001OMf99TNuWUL0rcvD81WHYRdNc2NadGA5066XNE9DKPj2vx8/n8B1Rh11CRkMCPxoq
 hRpqCtEFzHhIA3wT2DlYPHlwB1WRaJf1DJPzmwfLqBro6D5yCexsUp3ebQAh+nzEW1wBGQ/gJmq
 J7N8OLP3gsvzm/4H/Mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX1WcPOsYNet5B
 auxbqqAXCCsbl63kYvy3BidQVRmjJas+N9qK17cNTUQ8Lp7ny2gxyPwJDk9iB8+j38+5VJ6l2R4
 CSXQXc99SuFwLu9zy68SKZccvILAxCE=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f0dd cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_rQJ6ve5AAAA:8 a=EUspDBNiAAAA:8 a=alfxzDfSl764oHwQ5EAA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-ORIG-GUID: 1PyuEHleGaLG5ZI5Q9KIvbuSxuZhrAhi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057

On 26-12-16 12:27:07, Maksym Holovach wrote:
> Kaanapali has a second DSI controller at 0x9ac3000 with its PHY at
> 0x9ac4000, fed by INTF2 of the DPU. Describe them and pass the PHY's
> byte and pixel clocks to the display clock controller, so boards with a
> dual-link DSI panel can use both links.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
