Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260251;
	b=LEAvLigZJ+IVDchch48K2Ol4b0NC14AvCQSaaoijRA8wQXyDrYv27pMNHAbvzRNbPXAu
	 se9r7y/hn+Pp3rIVQXjr/LhGTRzL1ibXmTTHyHXEUBCM3ok44iXpb+CyDsmBhAUDKwJ82
	 iybWuKalM9SwDtii3nN8yqq7C6L5xl7mAZANd/xFEHTTBakS4xbb1T5jJpL7T4o5yYTVB
	 EeK8iyr0g/d9KrPgIrMPjQt3k7pszy+Z3nRLGGje2u6eZUVAYVxD8oPDZtUwyHV06Ev6Z
	 2S22Je0d12A9ycih9bAJlIFQOHpDdAySF1WEeG/R9BnWI3KZHEGbZ2+Oh8Xrlly4O7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=;
	b=5kypi0OMLMJhyf8GIXVnuIwI1FfaSck7qSlJM1gwIZW/PKJy2zRnx6hRxJ7Y9SwYaYmt
	 aeLFoOWPeHrZ8l6/tKCiyOb9NQM3LKobmlyG/o3TqiYTrfwAVgU+DQI/4+E442vX2x21z
	 FnZwqjHeLXfblAtQkpDrXo5fLbBVO2ovR5KQnwYT64A7owwDC+rdpZtQZy2NI5W/4ZQ++
	 7NDoxMOd9RoY+22a3kQKp5W0nqYfD1xMxYWuJ/HZLqsEEpllV542HAen0+dtXHAXWiVf5
	 MOc3AQZ/Fx8viPEisjum28Om65TIZq7+GhwCEFrctygGWFKVXhpggV7t5YXc/k478Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B09aaE//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJtXRR7J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABE9606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B09aaE//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJtXRR7J
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt9c367554
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hA5rpw6BlNw7gLU5EL8Sc3
	WaJ1g93FPENPup385ePdw=; b=B09aaE//msO244RCZclO/fNA7+t5x2ywn/0rEF
	Ib2G7UYzF5LGuj0henZzr4ZXsyRvGUaEwFtEdvXabb2NGJwrWgKBo6lN6rhBCKem
	rogLhqKD1Y+syGiaIRKKTy8zZ/ovSmmrItXy5bEEm9NiBmEo5ObFrbHPsHIYTwE4
	E0MYdZbahvDOzjWhWepNR85RsH37+kwDSgBveajIpbftHjrEEt4tfnvwoXEwL+vu
	OAoFV0wOmhGdSBzVVTBiyWxG/gDJU9UmiTeC007Ia1/gqRaCdyEbaiIAfh2BL4Zi
	f/k4VCk7iuYvRbkeHf23BmDFo+bh4KZyUPPwbtVL5W68IZ0Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2har9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce19537cccdso1386991a12.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260249; x=1797865049; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=;
        b=cJtXRR7Jo5kOt2qlniLTWa1SPkuYWRK6i+r9EcPfATwgOkA+UAwF74sg6pccuLZIbg
         4a/O8mfi8naf1CJvYm7B0PzntnoU9CvN5+n8fY8t5BnYHQo83K7OFB43egQQPie3Oh8O
         5XCW8pDjllgFmGYSSGRt43M5hbcC6PoorhpxLoJOWRSNwajKL2Zdg6Uf1GuxHtD4kFwG
         1BbpiGg6v2R219SBht2y36Aoae71ozBfasHF2Wq5oKykcD6MqZlKU0PSVIpDTaESATc+
         1f2EU8378CGPLxJCejBPhKaxPxkOU6vq12yWk+Qiyeeylh0a0SXpRGnRHmrnyjM/99sE
         Qgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260249; x=1797865049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=;
        b=1RNig/7a9XZE0YTLxjFpMwYbxrBANIQFkWsmTbrADNa8AJzcVD/0oQY+YcabEMMlpU
         b5WUYUElSiPVJppMICjgT9CA5RDNYSu/ToXkAAyOeG1CUj7sO5RVfqneWGj4BRcUmdry
         2oBHl+TNG9w6mWgxzMdLhtIM27eJ8UW4QLbBsLDGxMYF9WLJGtUloJ1ZkECQevQPsDli
         TaEI2obhHS4NJWGR6Il4o2SsoRtecqs8smr6zHUsufWNla+s0wzrcXcRpSZ4e5h96VpV
         B6fxJpKl/PC8a0CkRrd61235LxbOmaemPYMNy03CSWIXyk0CQ65yz23cGZM9iy3XI6qF
         fVHw==
X-Forwarded-Encrypted: i=1; AL+hErF3pLUvCzJHuKpV3WV8sZfJ6yOjHMk0507RP9o1wZKGXh0b1rSCmrI7RCUnpf8iVcqBgoy3TJWcNAuD@vger.kernel.org
X-Gm-Message-State: AB4q+uEYth+8WQ9snrlxnePPw2olOrLEVtIVRcsxTBEUPvCVXPuZzpug
	I5KRPcVOMrxnoCGVS4d3eQ3j8vQuiD7y/59Q8mMcFmHxQNG30q7U3PyohbJUFDAGDytyhQPd/io
	nFK3Qgr3HfFZigolhWWjyUo72oNg+pR8C7+upbH7uvxnO3B7GF+fkSCEB+FEU4cma
X-Gm-Gg: AZFdTZdBaEdx7RB2rtrn0EDcy83qKrYMLUiwdk1MtZ7VdPG2WUDBERVtfbrdFLZW3Lh
	W6RHjMJK+uWKaKiYlALTEQ3WjBYhW8wMnFQRl+sS+Y1YwEOMpNKlPqd9mCZY3Bq+26M6QQor6P8
	oHQc3/0mm41XPRv1Y7WZeI4vZLIjprbp0WY199cPsguJZ4AsntnZDT/4fx1gJcy+7PULkz3FaS/
	93v15BwDj+Yhwy/4SkQgM43gEfh+szCLOFY/MOv1Aqs37Xfna3dLZoP5FL+bnVvVskHg43xyI1O
	3DRsuh43inWNLO7T26S8IE/+kfT86epapdyiTMk6zDI9RsiOpEL3TE97lQjS7GVmkyz4n6H/jeS
	q3BPzsq1Zf48kr/7Er7TgE2ZnW20Tv+NZPrW4yFehpwej7UeGBi8HgGesO5gqCFgrC0m7VrY0Qn
	ZKfa31CVicO4/dkYRhlL/R2ikxNpOIw0Lz
X-Received: by 2002:a17:90b:270e:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b8e9fecc5dmr5057450a91.43.1797260249358;
        Mon, 14 Dec 2026 06:57:29 -0800 (PST)
X-Received: by 2002:a17:90b:270e:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b8e9fecc5dmr5057417a91.43.1797260248728;
        Mon, 14 Dec 2026 06:57:28 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:28 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Subject: [PATCH v6 0/6] arm-mpam: Add basic device tree support for resctrl
Date: Mon, 14 Dec 2026 22:55:28 +0800
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGkDIGsC/4XOy07DMBAF0F+pvMaVx6/ErPgPxMKvUEMTGzuJQ
 FX+HaeVKAsSNiNd6ercuaDic/AFPR4uKPs5lBCHGuTDAdmTHl49Dq5mRAmVpGGA+6R7nH2xYz5
 jN+L3IeEypRTziC0IZy3TXKsWVSFl34XPq/78cstlMm/ejiu5Nk6hjDF/XednWHu3pRb2l2bAB
 HstmWqM106op1jK8WPSZxv7/lgPWgdneicV8H2SVtJ0UnJhDO2k2CDZDwmEtPskqyQToKSlhjP
 TbZD8F0n/Ifn6pXMaPOfCGr1BijsJRO2TopIgCGNCN4q18Ae5LMs3NtoyoCsCAAA=
X-Change-ID: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260231; l=8034;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=zCg1MNtIixXfOfiJd9l6P50b6nqc3WYzkrmnqrvFkko=;
 b=6gfXq8Dmx8nHzFum3P9Fy3T5FFNtPq9NSJvi+g+TtQEUHsUQrq48SuN813vWVth/5gKeDbrAH
 Q3k4U6/DPQPBOtCpRw2y6aOX0GKwswJEptD7qr2zk7YjzDL/oeszlaM
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2003da cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=zO7xiSDGFKMmiMMs5ZgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: 9IQA0QGBpTINmzitC_6bsN11D-_LMzfO
X-Proofpoint-GUID: 9IQA0QGBpTINmzitC_6bsN11D-_LMzfO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyLU0wGV2Rm4P
 7Kkk8XSATjyZw3Lj4sDJfDv9imvAdXeww/3Tiwi4anAwkdem8SYuz3r/49DZcGrlLemH0invGJj
 1Z6cMT9CzqcoAgFUxH5UhI3buNqaDdJCBvDq72GF1OjOq208euaUk03GE3CT5ZBDecjebBNXNZD
 K4oUfHdn4S1KxH0Ht+Z0df28p1Pgzukzypu9/YxEo4kDqkZn++EVULd3NPo4oPHl53VwMut2S4c
 Dgqkc/+BI8GcSTVQD3MWIe7BZf/snzpBSBXo2AcZH3775CL0PqLH8bhiqG1Vf+d953SHTeFMiic
 +yaAR6Ui05WJnQBJRqlXWHhT0chMROBf1bnr2umg/PDuxJc/6Y21wDX2rATuVD8L9DrhigUYxLp
 bhujOVTyLDWc24Y26RzbBQANQ2VkXCyzo6D8gbCkRB5OibKJ6CZAOS96CkR4rD9TjPeexJUDeeu
 KmTsB2HL3IiEovr0d5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4EbOgrwOVGAA
 xDjdoU5d4jeG0fDSWuGnM3TPwkP+wFhCfUvUCEKu5xgudIj/CExBz+7Fm6yI/JLXuXTVDL+siXa
 vNkWgHxoZrWRvIOoPFLHynn5DRFZeZ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Arm Memory System Resource Partitioning and Monitoring (MPAM) with
resctrl requires device tree (DT) support before it can be enabled on
DT-based platforms. This series provides the foundational DT binding and
parsing support for MPAM.

Qualcomm Nord is the verification platform for this series. The new
Nord L2 cache binding describes the MMIO window. The DTS moves the L2
cache nodes from the CPU nodes to the root so that ranges can translate
the MSC register addresses, while preserving the CPUs' next-level-cache
references.

The patches are based on earlier work by James Morse, Shanker Donthineni
and Rob Herring, with fixes and additions on top.

Inherited (authorship preserved, with fixes noted in each patch):
- dt-bindings: MPAM MSC binding [1]
- cacheinfo: expose cache-id generation from a device_node [2]
- arm_mpam: device tree support for MSC probing [3]
- arm_mpam: memory controller MSC support on DT platforms [4]

[1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
[2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
[3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
[4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace

Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
Changes in v6:
  - Drop the two standalone fixes from v5 now that both have been picked
    up: the RIS index range check and the MSC MMIO window size fix.
  - Require compatible and reg in the generic MPAM MSC binding. Fix the
    cache example's reg encoding for the example bus, reorder its
    properties and remove unused labels.
  - Clear the output CPU mask before deriving cache affinity from DT.
  - Remove the remaining explicit RIS child parsing and the undocumented
    cache and memory resource phandle paths from the DT probe code.
    Retain memory-controller MSC support via its compatible string.
  - Add the qcom,nord-l2-cache binding before the Nord DTS patch, and
    move reg and ranges immediately after compatible in the L2 nodes.
  - Link to v5: https://patch.msgid.link/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Changes in v5:
  - Restore memory controller MSC support: a concrete platform user
    (DDR egress MSC) has been confirmed and verified on hardware.
  - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
    and add a top-level memory controller MSC example.
  - Switch platform DTS from Kaanapali to Nord.
  - Rebase onto next-20261014.
  - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com

Changes in v4:
  - Reduce binding to minimal set covering only properties in current
    use: remove RIS child node support, memory controller support,
    arm,mpam-device, cpus and interrupt-names.
  - Drop memory controller MSC patch (no concrete platform user).
  - Drop RIS accessibility patch (no concrete platform user).
  - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
    format; use 0x2000 register size reflecting platform implementation.
  - Rebase onto next-20261014.
  - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com

Changes since RFC v2:
  - Fold the binding schema/example fixes into the binding patch.
  - Fold the foundling MSC fix into the DT support patch; remove the
    unnecessary parent cache availability check from
    mpam_dt_create_foundling_msc() to keep it consistent with
    mpam_dt_count_msc().
  - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
    prototype in cacheinfo.h.
  - Remove the [Yin Li:] annotation from the cacheinfo patch.
  - Rebase onto next-20260918.

Changes since RFC v1:
  - Fold fixes to inherited patches into their respective patches with
    [Yin Li: ...] annotations, as requested by Ben and Andre.
  - Move the RIS index range-check and MSC MMIO window size fixes to the
    front as standalone fixes with Fixes: tags.
  - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
    include the access width and are kept as-is.
  - ris_idx: validate range after of_property_read_reg() and keep u8
    downstream, instead of widening the call chain to u64.
  - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
    replace unsigned long with u32.
  - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
    variables from unsigned long to u32.
  - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
    Przywara in RFC v1, into the DT support and memory-controller MSC
    patches.
  - Drop the "clear mask on error" patch.

Previous versions:
  v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
  v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
  RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
  RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/

To: James Morse <james.morse@arm.com>
To: Rob Herring <robh@kernel.org>
To: Shanker Donthineni <sdonthineni@nvidia.com>
To: Ben Horgan <ben.horgan@arm.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
To: Reinette Chatre <reinette.chatre@intel.com>
To: Fenghua Yu <fenghuay@nvidia.com>
To: Jonathan Cameron <jic23@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Gavin Shan <gshan@redhat.com>
To: Johan Hovold <johan@kernel.org>
To: Conor Dooley <conor@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Drew Fustini <fustini@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
Cc: trilok.soni@oss.qualcomm.com
Cc: aiqun.yu@oss.qualcomm.com
Cc: ganapatrao.kulkarni@oss.qualcomm.com
Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: driver-core@lists.linux.dev
Cc: devicetree@vger.kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>

---
James Morse (2):
      cacheinfo: Expose the code to generate a cache-id from a device_node
      arm_mpam: Add device tree support for MSC probing

Rob Herring (1):
      dt-bindings: arm: Add MPAM MSC binding

Shanker Donthineni (1):
      arm_mpam: Add support for memory controller MSC on DT platforms

Yin Li (2):
      dt-bindings: cache: Add qcom,nord-l2-cache binding
      arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches

 .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  66 ++++++
 .../bindings/cache/qcom,nord-l2-cache.yaml         |  87 ++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 +++++--
 drivers/base/cacheinfo.c                           |  17 +-
 drivers/resctrl/mpam_devices.c                     | 233 +++++++++++++++++++--
 drivers/resctrl/mpam_internal.h                    |   2 +-
 include/linux/cacheinfo.h                          |   1 +
 7 files changed, 437 insertions(+), 41 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98

Best regards,
--  
Yin Li <yin.li@oss.qualcomm.com>

