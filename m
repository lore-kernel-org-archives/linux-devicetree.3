Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136214;
	b=LGAT5cdHB34vR6FcALr9U7ZiJdVt/jbojBAY4UNhXMDm0V+haIxWE2SmSzvD8y/ombmW
	 a8H2sg8OUc0SoeUOgLBXhZUX3c902oQS9FG82kLdc7r6iaXVVFjHvTrERk5e1Q0PlzfZo
	 IpLDZyi2CkvzowVPuuZ1OVDcTLfOmqG/0Ktbp9lY2LhIvARC9E0xOmrNfsIxI2L5QOXzY
	 DCgPZolzj6Npfo22VNYiZ1A8eIHHVbo7kfCnXpwkkLKD3EAdLEF5Taz9GeqV/lGaziAY5
	 4IN/ai95+51Pl/USAQLETK5EUwvIdEHkThMmvr/yYzTguVdzMxTGDdXVBA/1DbMuDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
	b=lP2GPbDiPrxBjSE8q0eH/0N5Rp7iVHXnMu4cQjwhLhYHiGUOJWDWkyKoOdm2TF0d1fJD
	 V/OkJmfmnLJfwPe+UZxDyepiLaOiOD/OAu9f5s5bZ9WeNQdrr19IKRgxTYIIcTAApEuAy
	 SB1hFP4FbnT2+rGYe/j3yJcH5lPh/BSx3rU0RQg8fzGt8CNppERo0+hlPIVmFacLH0ZOL
	 RLP11/Pa+lJsOScPUIq9Z5FK/BvHglI6zEhUjkTtShf2MSzwwVWJwvl2Q8alyOwCHNM+E
	 T8wNVNETJgCdb67echQceIvkwtb+xe6TWxtBDmjG7XYadNlK81x2bDczv8vwU7Bppew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUuIdY9G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D84606A322
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUuIdY9G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1UYP799974
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=; b=YdvHPF6v0kDMote3
	qkqZA+Vaf+aaEmTpPQyQ6nFYbApiquXZBEwxQHcNshJ6ctAkoa1kdg5cc//1AETY
	neDrUtJxbk+SVR37Um4KpFPajmgA2RissyNliIcvA/xZy01vLZQlVPoASpyFYdGH
	0o2wlpadi8SJeJ+PSvRVZ8F06SEJ1tsiP01+DmpG+cqiHSnWmwUrfm50u3hcSRWc
	6wP0XdbQzcFh3WpEttsCABUOI7Pax8YT6RCkb4zK6C7GgRqPbMiNDqG8A1sgvAKZ
	RnG2rlhwKcfa2/bSlaYfF70JSAJe4znkUVonERmheElauDlIxgPBpeGo9+moXQPI
	WElGSA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2a3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:43:33 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so419986137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136212; x=1796741012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=NUuIdY9GnwS1IOHmDkOLtGwMikJWb6WvQvKQerDW1ILaXJdmjPlRYYqZpOyLDfHiNF
         fI4+sOKGCWlRokEp3bqUjgskokKHlVuqx5YYjRE9B5Dp3olA1mMudkWxMyutuvjzfIt6
         s+gllsyvMUseItdw3EKWA8mSnYWI3I80kA1W9OMzqQSLRCRMhicxL0Y0b5BuGlT0dpFP
         xYLEaVHHCnDMQQjTG2rAtxtQvQMuHGeFEzwEdaug5xPo19HYqtx5HXo9NgWmAgiMbfI+
         QoiC30mn4eLECrXNdFIsOGSqgrKIs9hXDFfxqN8inGmM/k29Id3v451Q576DaeDqfc+A
         NLOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136212; x=1796741012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=NIlucREMDn36Qa/TyN3st3pxXB7XruM+bAXIe20WKGEaz9rwLGGbCbE1vaaiFl8qXR
         REVgal71Asv2H1fNUTq3gmGsLbAdtqAsZXD9fGjJ3dfjt9PH7/d1u2t57hy/SVpWp0T+
         f6EIlUQgbOz9qw5jP20VwkYi2sNWLh++3y/30Aixwp26f3srf8M5GWSRMHtntrlMZMrx
         YCytDs9h05KW3Uw5lyl7uhaH9XkF/Bwr2bf80pgP1fOv5XXeg3TqqpAa28SAjjOdq/3A
         VErfSG5l7p5LJ2s/1owHqbudtexgbQTrApk+U4s35kHFxn83usutl+ajBvD3p+N+7BwS
         k9OA==
X-Forwarded-Encrypted: i=1; AL+hErELed30Fi18OwAD58RZAgt6C1IkgCAfno9O5ylsrKWKQztO/g2UwWscJ/NTdEeLu5C/pPCXjEeYp908@vger.kernel.org
X-Gm-Message-State: APuU4Z/oX4czKbgVVBCP2EQcRY3XKKwVpe4afTUJs4QcK8wJC4YJ2ETF
	AbdEA9to7VmFpic1kLtX1zGYWmmWDMDn5Y1e0QNQbHd1iTauSfY2YKKiRZqOfNXcnyzMI7oqbt+
	UZfyfWGYDR1N6O/xwuhi6/TkL0X6bXCe2LbCvR6kS5GFZSMAAiziWl+VGNn1zTquW
X-Gm-Gg: AZFdTZctX7PGAm++Ce6qErJSOD9PFm5g2ApvB6mRGVnhwN5/+ikVi49R9sgUkUfO+pG
	Pe49nOIDFs6xjbYVWio/tYx9UQKUGcjm1SrtsOw+Qpx0XRTceW7GdDltoG8fF1BLyMsMQnS4m1O
	t7KNi41upIH/lEbsUPkldt39bsTzLWGhqygq53xZu8LYXceohb1E4lL0Kgg/vUC8VSVtUUvpIya
	2YNEovz8xshLAVT3AMdA/GK6OM/9KNBGWaI4nJ8/JPWoGi19AKhtPf9hup/WIr80kEdTJ9QVfvE
	MoeaRnd+9KvXz5uNXXfzd8isVPQ15lxA196WYKKVBAIgRSFUaqqdO210p4gizJT6j0eJ1cvBKys
	jwxCgg2cuGcNpYlJM70OHuahWbAXb684penmIc10gB5R2WTHyxCxj2zrkB/V0FNb6NyLfBg==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871788e0c.2.1796136212462;
        Tue, 01 Dec 2026 06:43:32 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871730e0c.2.1796136211929;
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1249515366b.67.2026.12.01.06.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Message-ID: <05a05a89-64d4-42b8-bfa7-d0e98730f20a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:29 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: x1e80100-romulus: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _kLJbKIVfzKstaofp6KdSZfok_GRKU-F
X-Proofpoint-GUID: _kLJbKIVfzKstaofp6KdSZfok_GRKU-F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+kbVSxePC5tM
 9UytocI4YoCfSRtbn7tSaURy8F2j7+X6e/AmGpkMIQKo6KY2G2IFA3hzb9zBeDxGLKcN03HqtlQ
 tW+2u3I4AjJ451qPqM7wPhgGltkgJBQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX4Fm7o/LvBADS
 HO3WWE3tmeSYKvK7JfX9DUVhS9EFWTZwK2Iid0oVf9QZZG2+nqyp5yHvF2eJF4KnwrE63aCvsja
 P0mQzzK0oyN0s43GDRuPlT2Ubzl78jgIIq2K6VUxJvMT+ycDJH2S7BPU0oCSH8pYI34pn0jFgAH
 aq/MTrd+etJmV/uN0lFPxE4zsVOxSJ0rjZvzc8CA34AnJmoODaBiTyaT6jhLcXO+tliB0EIvTdX
 nOEbaVwS5LKtMfDiuc2kQizvKioEN9DWLeBOKDekFFPDlMjijMWbbCp523TOwQFdqiIFGNpanSC
 OXjwfZ3cV7tp/cEA23RXHnssj/o4lyyCHayrQAqreBKbFqgyWxYKIGXKr70e8RPsE2WfV+nDR/3
 L+/LWPnKQatkiHQBGuAbyzEE1Nqv2VwJGOkBvQGdw6a1yYdpcZLIVoBcdFC9wZDaNP7DeUQhNQl
 GueyDpecO8ocaWTEhHQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0edd15 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=TZQb4TzLhJ-SbijLUaYA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Surface Laptop 7 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-Romulus-tplg.bin, is built from the T14s's
> and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
