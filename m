Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952709;
	b=kMAH8SSOHOmT88rvbJW1En+rzY8EIrQAqysPrC9M6JyctXjU/OlJyFldkNHzwnaCWxxQ
	 F/4g12lCvFqxLWnBPbGdaKOcYQH/cN04in/DhE0pLsOhWO5pXhxS8hyymTgzOyxh3YpdK
	 quXB9ZoU4oheY7NSgOb4DEgE8t0u8C+/9OvC4d4aStqK7saLsHOjoTbfzHYhpkngbxywa
	 h7tA7kXH9dKsygH3sPewNxUR8Q/CidiAjL1zErk3czJCphNpmVgvcopXFbpedGHcd/G6O
	 V//WV9u+FaOhdjTLuUSOw3mUqhlc0814+HWg4+cEcxW3RTgyv/4h13FP6jc05acoQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
	b=lWz5yGx3h+TPX/jiF2OsHcyjUPuwp/42SLN7cdgpvtrzBbxAUx6a5sM2RHy8f5AhQ2UE
	 DdKfMwpWNGFekvDNOnGZjOE36wTpKX8NdN0WKaOT8K07Og6exFMrG/4M1/V0KKKhgDmUZ
	 twUDJCGGvxCKhbJtR7Wjoh6vdd/SjMkLRYEk8dDBrFIcdilSrj8wnZhcVXxT4A+z9Us2W
	 AmCsQV5E3SJ21B41Ac7uCWe5o3Zrd0Emzdz8VGu95PrWcsshJgeeb3na2ak3Mnu+zzVoI
	 xlr1mB6p31dIiw8j8WacER2X70LsysXQs07u9+j8ugIH9l2pTWEnBq5k66OJa4JapBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAhrUgKA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irTMknDT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC854606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC854606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAhrUgKA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irTMknDT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELTRN1304003
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tlbx0QDICTEEDFn5R5OlFx
	Jhk694kaFxFZZ/4GbO1h0=; b=fAhrUgKAUJjuMwEEZw0nkP8/1oBIdzGVY3WBhO
	tyHRpP+eW5ljx7yNQhWzTP1L5ZhPI/q0de0vnFexxtIb8P0Owjs2UapuuEPfHGBr
	e0rclGz86KJz5Vfendrlecxp2uKQdKU7rhu458SvvLt0YTIwXhCgFRzAaGZUMV1z
	f4iqnrncfAJ6REDwZLQHyHUbCiJ/IppeTAt5suBNkjtXIhuO8vS48NI3WzBi2MBM
	97QSM6mwjhb+Nwm2vSkVbXwI84fmj1Sq9c7vyrLUWeTC0gOPwf1nhWgoLs4zNphd
	QkLpxxmk1Qa3te35Wh4eXi+Fq2MBYdrl5FLtMPpmkq226vbg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5nb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95266775625so158761985a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=irTMknDT0BNzzDk2TadLp8/CYOwaKdWLZZiVMVXMJxtbt3yLkBFV4NjkhPbrNRqfF4
         SdczMBw9UmeqJE1oMV2F8gKTnPrtBjcyhZio1BglfclRJ5IRvnca9yAHqmTIyWVYrd/y
         z9gbYKuEmaaBf321t2gIQVquwggiUMPWe0/2Jo9Kx+xcpRDY6xVyEhz5ZGW4V+5frwKY
         lGZ71/HI/Ka7JpNVi3wgVRsivgVLhijPBLLohNgOdp36A8g0vXJN7j1w874Eu6t/od77
         3ACSNxKrBsAJeU1sU/HwzOoIwj13psrNB6LwPYqDbKZCVLoNvMnys/f8C8ORLR+Lqix9
         NGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=O4r+VFDPG72Yi6hJfbtnieBZpgLJu+gKvllW5ZpcINiQjkS1y4cuuZCZvYnoILvhcG
         +X2DdjnHlY9bdxfkzv4Iuz/aeRkxuvMsW/ZhESdbqzvB5sg+QALK8q9EIthUL/ofCmLZ
         UyGWHDJ9LNnJM6wkyxFxTERimJpNWSsBu2/f5bljWAK6h2Dl69cK0qD0+elUZAYOj9LH
         nESf3HDWud+KBTBA8ksLUVPSuc8kubwL2Tz3vPif4/S2Y42rLRxpQLFHnt5WTEd+yz3s
         11JNXnIJ+VHY/FoQ0GhdLJOUMPFHns5mCSmmEL83SmXuk3OPkn8PtmJ5fkJGB55tGlY9
         PApw==
X-Forwarded-Encrypted: i=1; AL+hErGECgX7h5bMwrAlDQQ24mJOz1OgrKE1CfRG3488B4th27F+As7EJ3iyLFcHmlQ42MYH9MVF57Npbfjf@vger.kernel.org
X-Gm-Message-State: AB4q+uGQBXmZE8Wp6M7XB2tng6E31uvEGBitd19yESmFaCpODogVLC2i
	VPLzkaQZIVs/yaf37H25jz3zja44RKv+gDO1ZL39dtkytzNqU5Yqv/xYWy4Xcrt+kvrJMVdHLzf
	TAuSo4qIt16Bx5bN4C44uN8vlPc6G4PknQ9vEna+BWE0s3TByIYGJjk5AjbC1gmjL
X-Gm-Gg: AZFdTZdSJ7vhsRLrKIBJBqSk/C7TbmXCezn/aUf09vsDlvtppAlpProuiG0pelYcZHO
	nqOK8q8CRxZFwaVldbDzav2EnbIZqGGmPk22rWuhSdxLjhQ1jGey7Nwx+Fv7xpi9Aj/Qzxnpjvy
	1Bz9KmEOmd7vbUnvxzOPNn8X392gXA3TkUqLRwyLvXp997wTNFShixcOc6Wj6Ffv+mxX1/pEU5X
	j69kffctlSSGxoKC4hc4rkcbpnHphd7tX9SNBJPSntu3fPjIGH0J/qY/vfQnYxYQCSPBB3ItsRU
	ivO+wHebA6LFwmDtgHpWyMMqDxiiHdwED/y1at6uzyO0AqWO9HFYi8Ffg1cceKROWkPLrmTAr7d
	AawvE7rC2HWun44i1KfPefFmLDFLJT6LsD3GdTdyiIEEEimSOFtzLMTyhXHcNlI84Xt8esizshv
	YShnnuUg==
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397087185a.29.1797952707043;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397080385a.29.1797952706583;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f293esm252327266b.33.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/5] clk: samsung: Number of clocks cleanup
Date: Tue, 22 Dec 2026 16:18:12 +0100
Message-Id: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4X07JK2Rg+e/A/DYdsuUIVWu0A0h
 H+3xbuXSV4yM28VTMkTi0u1ikSLZx9DBn2ohO0xdATeZRZa6rPSWoEdHsA48hw6CKkgAxqySrm
 TbtGJvHwmav17f701P+bZ3MlO5ao0es9TTJ9du6jS+29YFEhwiEa2qI4S5TUy168ZBxvHsc4hm
 m3bvrUPqZ7PAAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=A3STqU++0ccyPdd1AWCqHIu2kP1b5kJ9tw3Xuc5LGUE=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS5+4D4aRcccpDaBtDkRBvmxnzc7eQRCxEzs
 2qXKKMzWzaJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUuQAKCRDBN2bmhouD
 1/VlD/9ojJ4zvqPa1WOtAgEfx1s16X304PEe2uzLpPBGhBAIduYUM2EjKT6M2VOrTdUsSqDSYRF
 Fr9qXFjmaMh106U7J4hNZHNDPpvm7e/0/3sGdDQV29KzbesTFQFOyC1gt/Cvkczz5JJC+CRl3YI
 fLvu0sr0ktB8vxsT4oI21j6NOA/+srsyDyFSbg00TatK4BaY4hw+cmCj9O4OMHwcchGOM56Sjht
 JvCjP9Wl3ZD2xhAKO0z3jmREnUhJwWiP6E61Os3gqSwuOHCh3b5vcYE+kv6OLWJlanEklpdF8DK
 5XbXnOgYY85FlfaJE6g+JLB/EGVLwdTjKO9KLjAbVSUAWOXGKzl6TbAI4T8Vq8z/NHHK6RNx76V
 rHxc2oPygcZjhF/IAkBZmwdlduzTlbCDZoyTuOj1aY/oY6omIlN+G4JC+VcRGUdz1uxqWIMDCOa
 248x+8nThEDRJmoOKP7skEqk5aOyE556jIqntwao9DvLYcqltBL3H+bK/lrKYugGkUks8tJbHAM
 NScdpBwjcQORWnpQd9pYJ38AJJ66M7BlHOqw6+vCiZw1aGxoOamb8DGj2tJUIXkIlCD2iLgLPPu
 PJJrkw37SILP60cBAewJUVi+A9R+zwWfz7bk7ULhfRvZphTMoxS0UFV8C+f8BKeLX4Uz2i8ytjS
 8ay7Y7XV3RncBEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94c3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=29QTWz7hvof5zbArKk8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: kWjIJGpLHZNqkYiUdJcm4ZgPFQSGx_8W
X-Proofpoint-ORIG-GUID: kWjIJGpLHZNqkYiUdJcm4ZgPFQSGx_8W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX2ay4gjiXGXXp
 o4C/wDZd3jtGap4wj/DmCP/qC4Hxj6fE9o5R+O1crxp5WOm/n98xgqjIXztNPiulde9VSObBWbp
 7DdzJRUPCCQUvYop0upgT6gCmClKjc0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXwjf3EEqWFXuV
 P4CVB9NxUNBnO0KEmf1xlgFFo7h/htRC+Yj8KlMrRhozcqVg+6uKlggHzw6pz9HRcVeYYFncV7i
 ZbfmEr/MwZVOQD1ftT+JHAiOOGNGkWSCHmmCuPbmNrkT3qk44g/x2Ph6nMasM3qxHGAAxOZOkHa
 LDk7yBpacAd7Uw+ai+Hmfh0F1oQNJ1LGfehrhVxGo3kJH9+8PWEfTmlPWRqriJ6OMwx+hXFt8Pp
 QmQszkqRGNnTAEe1t+4mA0NyubTRCRq2KBQId9xjE2cQ/9jExIfTjCnO6EmbMQ+qgiFLDVOrh7G
 XW4w1nXyz9CSD84Vr/n8sNtr/k+5tQcrp775NzbxjkkjT5qpV1u9AXCJxCb4fkRK853FnTDvxmH
 8zqPgZvOjJAN3AlOhAKsuVVdoA1OQGJvrI0Qv8C5tkmAucqlykYAa+oC6qRqSRfRM9hzMHwtUbF
 UNhyjQyH0uuDy6PQFZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Changes in v2:
- Split bindings clock nr removal patch into two
- Tags
- Link to v1: https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (5):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung,exynos7-clk: Remove define with number of clocks
      dt-bindings: clock: samsung,exynos7870-cmu: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

