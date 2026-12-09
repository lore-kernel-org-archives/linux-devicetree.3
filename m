Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846414;
	b=LlvepqARxgLtzD/PQA1iH7/zS5DsxxVUFrLoSgf5FI02lzpCOkwxBXcVwul+TX7aCbvG
	 ufddi9auxMGn6x5ZrWboH7dLPpLP9rYWi1VgF53Gx34VUAjtha72y/5vqzAsdXtWCr6IN
	 b/i/Q/x7PNSbbJF3W2LrLiRVDAH792a5rjwNA2bMX9R0K8FAtw7fprOEtJEGC3J+d79ig
	 ixVfZOe/ehSglA0tcn+CF3UFBeMXlOaQhRtQHPTsoi7AJhfl7kzBI5sUM/vL4/f6ConYN
	 iiu9bLSTpiNOozKoeP4lZTUAxa5hPr4YMIYgGwTFod/yPjXNu4lT520cPC0w+tZlyfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
	b=iq8wpu1oZ6F+TKph9YlNybcMlR2ApCXfSNxJFRkFCP6vf0W19v/lyxhyPvQHKJby7nyO
	 piFqKFzVj4bbDXXwCB1sZM51NZmJmn8L1lVz0JcVB2Wt9svMxHBVhNqKgyKfkLLVoYXZo
	 uZEViNY6wIfCDGK4zDlzH0/TILeeuSXESTYRRgqNhZaxUrV+Qboo3KvhsceQQUQSCg+gl
	 g3TBt6IiFyIXFy3yR32AMxPyGRovpkBAK+TEIj0Mxr+Bv/jAfp1EW8ZZOhFGO6w6l8ALi
	 Z1iIJAUqpIMw+i9R3KjdOXxwDfVX9PnOB0uAQYVttNiTaPQW1pvotxW4Wm7E1PDqgkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NG6nuKN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg7hm1Dj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235B5606A327
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NG6nuKN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg7hm1Dj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fsk0k1137470
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 20:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0Z
	dzTkp9go=; b=NG6nuKN0sXBRvejlRutKXrXjFTDc9bOyrXotlgUOld2SiNMqLBC
	Q/Qov3IFRmtueBRhggS9PbuCqNN89HMVmBzxabMssqsHkMer/duQctjQYsj+fF4n
	wQpU9AXJInqOv0OCECB1czzIP1r/HJmWoGL0YTnZYeeMkA+1wBC2JHxz6JiwlGCD
	j/2OCs5SpihuAkdS72dvPGW+Hxexyjune+fN44eQxip+cdlv52sleeoGbrje5yeB
	AgBW45/gGW7lw7B6lVFtGnAVVkIpoYJyLZnJ2/q5AYZrqFe1TQ3BleH3qAw2W4Ci
	CGaEWYnAs+Th41DdYJEELVO3Lk4tO5ykjuA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr9k87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:00:13 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1614979b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846413; x=1797451213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
        b=hg7hm1DjKkA+Jml8MFss4eVt7JWOvTJ4JJkG0L4X0vQlWxIGgS7PujLGqpojnJyKIs
         1/d8M2KBPC9fZhxs6MkZu+3wPbjrBMCDQRi62AQcRJ1LTd0EetV8RVxBlphm4YBesZ1G
         IcheXgd41sT51isRWcrj+raIGFnTevjMEYMrYXtEp1Ttcf2zBHCZhgy0JnIL+xyXZRI4
         okiB65iQinysTq3NDBtXuTSHIlGjAs8HubtAZd9BC6bK62ZrMAGF7YC1TS+G0xL1hn3z
         e4eU+JFsEkwLmn+QlvmrTbQn3gk285lrp8Zm/z8c6s/V86Yh7Cc+pnBOyxd//x/t710s
         +lfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846413; x=1797451213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
        b=LZslibGJ6WIWNlReXW8gZlBeuV2u00rqg2NXoRRw4Jx/5yLp234hQu9j/UnDu+Klon
         6kywosVPy8J0SNXD1F3X+VJHmEoMeyoqzgebOESKPGUfFxp2fFFn27q7XyMdCNLHcdam
         W+gj6KKJOX93stctdqhVV2kla8FabOFY885s2lbeXhjakyRmkXcfa93xzNkFmDBN0JSu
         35wQnUq3lnKSt8wviKtvAoIUqy/W7du/5D+dHuF/DFKeEeLYyaUuw16mrYczSuPtGdeX
         wj3rE4kaCzO7hpzay/QEqiE14Vnwm8kuLYmpJpW4RQrc07/TXkMSFPd5wxMBwkyddbez
         qssg==
X-Forwarded-Encrypted: i=1; AL+hErHF4gy00w6MQYYrqk2ZaXvc5P0C3iJBoREayFTISAm+zu11S+Kk369z45ARExn4j/TovmgbdL0K5ZDA@vger.kernel.org
X-Gm-Message-State: AB4q+uGQis6n46SeIcM8t3J9Agn+CrGjE/RW7SGiIpjdWYNQYSAueJa3
	GdLSBkHy+0RL5OhfXwO4Wr9soYoiXMk44LApmfSfDaMN21RrNbsWpuJ/wTMsIJQEon8axH3LeWh
	hY3q4uHTL++JukcxBGgBl/NwrkeTKSrLP9urPfmz9+eoz4aSSV1XGCcJy78oi9uaQ
X-Gm-Gg: AZFdTZcSnYtMKBqixaxy1EV0c6jQJK6Ge6O6hNf27zaOE+NfxhiTrSaKxAI/+4lDwWE
	7RrESO86JYOCluZrPd03aBiq0yxiMe4qdxj9uX0KMoy75yKZ5B3i2ihuyf6rKfN8eF916n5a1Ef
	YinhtuPidS2puloEd3OeZS+wjouJgMQu49oUnkmvcKdkPgDAFVcyyOC+nvpoWCW23o5/uOHO2+L
	XzSP6BNgVyRrlTda3DfDDd8WciXen/zyZR3Tm60K/RjtMeJYvVITnNQdkzPY3y13STdvMWDi5ZD
	RVWFa2ruDuSGe2VgjN9DLu71EJN7Ug1h7T0S8WX/iUPl0lN1lESSER/IM/tObECYHTMGi1OVPuq
	two7a9MRFcOmTQa5OQMpIcBhdfV+Y5VWu39KonbUuK3T3Pba+v2xVp8dhlbUTS0cWXJ6oVBAmy0
	bcxiph1u/nrAjyqJBrcELdUkXFHovvOzU9621EVDiIP64De1bAO5ZIOIex
X-Received: by 2002:a05:6a00:8c05:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8e4fc865f49mr4491248b3a.48.1796846412443;
        Wed, 09 Dec 2026 12:00:12 -0800 (PST)
X-Received: by 2002:a05:6a00:8c05:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8e4fc865f49mr4491204b3a.48.1796846411773;
        Wed, 09 Dec 2026 12:00:11 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:11 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 0/2] dt-bindings: qcom: Add Seca SCM and QUP wrapper compatibles
Date: Thu, 10 Dec 2026 01:30:04 +0530
Message-ID: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: Uyjj1V1-1VLBBIW_nx8g-5coUOGXerHu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfXzCpeFXDnZT0U
 mNbga7DklPGMJsBCGtwHr4nfVrzKX1WK23jbgk5ytqMexihQqDTBMTQQDWn8pmqrh5OWvH3hEcV
 Ce4wjloxn71KL1ALFMhJr6eR+Rv+Ia8=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19b34d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: Uyjj1V1-1VLBBIW_nx8g-5coUOGXerHu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX9bPd+QIuxxue
 br4s3EGRZt/c3u/4BKmOVPX08Er0ZGTvwf70JkRv59VBOQbEfIpZIZpZmdVHSW+lP+7Bd3+IkjF
 6pp8fd3JdHZW1+5UnLt2Dah2G/iXowyajNw9HnT9jvFYg4TZbpVtzWVYBM6i5pJvAMtCXCtWvs0
 kKCpdhKpqZM4RmixeMLdpG5pk536WPIWj0z48upnEPMY7vXfR9ANGFdUxsYxgYJO/MmOf3Ic0Og
 7DvwwNea4UnLjt2qlb9xlLRKSYzbL9J0u7zl7m1os00+miI7h4Zb9wGLJhzt3u1WBtxNcA5LfTQ
 4XvlMvqftLj46rg97GuW2F1GJKvM3/5/miavzHoIdo5vMm5cZQLhhQbS0vC4ViuW3uPSuMVHUL+
 VYx8+t2A5Hy/OjFv5JSysrGaKsWFBS8TrB4S83wAK30mQT7D1qdwlBaS38+zjVHu1RNDOD7UqGq
 Lxi4McJLoQWRFoxx7Ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090075

Document the SCM and the firmware-managed GENI QUP wrapper on Seca.

Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- qup: use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)
- Link the Seca SoC and board device tree series, which the SCM
  binding was missing (Krzysztof)

Changes in v2:
- Send the SCM and QUP wrapper patches together (Krzysztof)
- qup: fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko), and explain the qcom,secaau- prefix
- scm: use the qcom,scm subject prefix

v2: https://lore.kernel.org/r/cover.1796219194.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
  dt-bindings: qcom: geni-se-qup: Add compatible for Seca SA8787P SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

