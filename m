Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760194;
	b=OEnYc8lsb+ng8TkZJxRgxPhoh8tAwAB1r1jeKIBWQqP5stSRXcxRA/B7Z2BCjSI7IO4W
	 7RHMQaZtoGntHi1C1kmZiMyqxp8IyqAxmDJ6XD6YdvJzVwTQbOrGZSP/kCJvyHYQdu3Kf
	 4hNXdSz9TBgfiN21PxNbdTB4MUBSfYb9tp9fOiTcL6UDY8gz/HgRuujV58kToJtq389o1
	 iyPIwWdvl5/JUpWxvr5dSBsqvilD0RRYIO9O5nIFQCzIN9X7nQIYj7XujiN1lXAF3sqkF
	 wS/AY3vz0XmmOoLFZaH/CpqbkBe6oErNjKQ7HVxYxSUu+bUbyv+d4xOC3k2PFguzhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
	b=ZUi26N49o5rdDjqiDiQBMw+4POxQPa3tS3BPgajcmT0amoIzoMgnrQlbEsh+csTYf5pR
	 OwzBViR0Yc3WdhgXnWlyotV0b94VjFDH4yTgZYD0hwYHXiCtDhr30vE+V2kMAkFzN28JO
	 AYqI38L19toiysRDlte6cnTjr6pt9667KhovdjxqK2kv1wUwB79KD/RMQCzhV62M4S5BY
	 6taJa6xlZ0gkc68F4kX846UfJKwsMfjWxYxbXp2eCK9vMjLTKJvFM87OSLzqna1qgChov
	 tkbZ6vK/APsCN+DPzTLc4Zaxf36tAeROnpfqmE//YfRxWulqd3lTNKuk1M2+aueKejQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F014606A335
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F014606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Jwfvk3363614
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 20:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yOg0zTXZn3z
	5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=; b=LIa85zISa681w12jbz717GjF6mZ
	sqzPcp1fIIRiWm0cGKSm8jI8VBDliwlYXvp4RWTrKPO2sssRPld2Zha380ov/hDZ
	oq1OrSS3MVkOmoaADc4VjhBWQiG3WZIxkANjWBYbFN5dz9vqEBnHKcub7xtU6UPO
	mqxhNNcD9VNobhAC9sAj1yKpBfeW8fwG8S2rP7bqG7Lxk6hJNMjDZ1kXLEqGswBf
	eOVj+39cVjot8rWYJ54Xy7JXVEnzL/cOmP0ZXqW7fEsSkkfQLlli/1M0akNTVUBG
	2Hupt3Kh35IkAAIOKdeID/CAhbS69aySR+VEh8BdwGa5kEjnuhwDopNaLAw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh900nw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 20:03:13 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so106308a12.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 12:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760192; x=1797364992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=bQlK5hvF78OMkrXEoM2BhavhZCQqrfMJT4+jL6Jg05CgosZ4YtuA19fURlHQv5lhek
         FyqIZSSQocvIsT3nx3bUmoIdzL1K4gBixyVxGycvh5sgI3stUNuvWqddkcBAUfeiYyb/
         youyIacrGkarpyEGI4J0+sl5nS79/EBNki6GHlb0rDMKm445RS8aOWMind8bII4p3Ts+
         VvlAtFpEZr560oObiLLZwBhUHqxx0mp6Kqul2wZwKT1EgXi/3Jv6f3ePl/bZ9EXF2Twi
         eP3Zd02bbRujQ4gBG5O+27gk2Wo1uC93u1nwIgk70SZlPqycS90tq+e81k+7blUJtfth
         4bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760192; x=1797364992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=F1YfG2lSscoZfz848cVWvK6d97Mz68YCFdJ/K7hkQ2GH4zQzdRGENZjWJwwb6jnkAX
         vLXBBCzCJ4K7g+LYiwggxPZqmFIrt9WwvjOIguPzIMp2d/SEFBeqr9ahSZgU6y/vufMP
         GISCY9GynDAhQEQIc0Up1hGw23OCGJvUNMkwsvs/O9nTI7i7UhoazauT4ABIemvE5lC4
         5ImVIa2X176azzXkiijtyHwuh5TUcoquVlQMtda7J35IPGrcY8ZctkLsDW+WeRn0VGGn
         1gAj6vTUVnwHz9muw1UH6fbWtvhprNgvSC0KPYNaoC1fz51Jcl7U8PAT8RVMdSs3ynjd
         EV8A==
X-Forwarded-Encrypted: i=1; AL+hErGHo7FulsISVQZqcWAiK1FBQ4ARqIK/9+93ojSxj9x/6m22l0PBZnWiQ50Hh3yViLCszEgbUbU1aTlP@vger.kernel.org
X-Gm-Message-State: APuU4Z8lUsiQpu2KC3AZZ0yjCV/0imk14WJt/MZBz1Jwzj7h6ENUvKPV
	pwU1+YXcF7sEfQ0jjq5m27TLlN9nJw2W+3v+lq3a7GccGXSks8hniaBtYcgK4inosO4l4zImpGV
	cWiXsksPdusJn6baJujJCelcQ4xCa2uAL0+xP5sLHPxwK9p5Q17b+N6rezb+rkvh8
X-Gm-Gg: AZFdTZc8kwbRxbR7D6l9CqxJYG5FE5ql6rdQDOhXZMsE2bCOZHIUTksHtSRvgYAVXoY
	45wQB/zXsSlZiAs5Y+jOzJg+H0ElFE7go0Zll1/c4hwoYB/x6jz/cboXbWCtH2fC45sfAkTgjRJ
	Jf0GhiUinGmxX+YSRcf+sohtBejX42ewpxmPgANNZL6lFj5mfRubv1yhJSaeJ2xcMzITE0Ip4Fu
	jZzyv0SPLq+xird3FW4HH4a88NEiPe/NkhLZEPF4W8XIfPiZGVdo9O0S2DQjmcTSpDUtNEqf5Sb
	6a0I/ZdOuUohcZv9QEM9YaOwRALbSMu0Yk8c2sSXO/NHwhegyFpNFLuRxA9WcLHZj6DqLpP97dX
	ocSi5EZI8138kRlyAhErq6rvk42wip2XnDUs5+jItpucnOFHZj5azrGfSsvtahgJTvKI3TxmLEr
	qkZ9dcTsjacYG8JcrRHH8w/yb4bj5qBCuUGe1ZSfQSeWneDwTa5yewccA=
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391985637.2.1796760192287;
        Tue, 08 Dec 2026 12:03:12 -0800 (PST)
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391949637.2.1796760191816;
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm108749a12.24.2026.12.08.12.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  9 Dec 2026 01:33:01 +0530
Message-ID: <20261208200301.937195-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630527077.127483.6572019673222177957.b4-reply@b4>
References: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com> <179630527077.127483.6572019673222177957.b4-reply@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b186281 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX+mWRWzGRuhj2
 SYt35hi84xQKNdHbSeyz1gdSeqadf5/XaiLeLxNmPni3zUMvBa+raqlgBZWiaS2CMajTH9I2UNI
 BNYcJcjKU9KTFUaxgSx3AN67lTdAMXNk5GOtdRko45yZ/106LM/QdMjaTrpwMbhi/FttjygUZAl
 f2b1EMFIH/z2lyUG9zhs2KJuNUJ7s70z2mu/iET2ATtRIyeqZ8HXynXqjMR3qn0k8OV4NwzBX3d
 U524vLLqCI2K+BHFSDLPLU7TYmMW7ctVgZ5nO9z2ZXLGa6m7JU2Nqu26dwCjai5L0bYnTdbk5xF
 KgC56e4XuquRa8P1t7EvSHQ/Z/W/GPwMlUNEgW8retRRu5LoxKvAsvEAP/8roZHOOCnCxGQYS+s
 WlRF9hVJKn7gvjUdvH1CP7vHMaH4uFKiCAnoO2AI7w3sWv3hzQE2NDwDNAbiEEiEUHeP9ev/mBw
 cYho6irhpq4mYKGVunw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfXyv5tT2ecz6KT
 jpUD79TFB9iOj4SV4NtA+dia0rvNQaQcJtBDp3iBdz1iNHcMoWgkIrcaApKxwDbSZFvDrEBpxfs
 WDc0zUBprkVuA8bSk9kPfRNObEl6cfk=
X-Proofpoint-ORIG-GUID: povwS41eToqoK5VnNP6sUbKCe1FQGGc_
X-Proofpoint-GUID: povwS41eToqoK5VnNP6sUbKCe1FQGGc_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:41:10PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:52 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
