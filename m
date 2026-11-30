Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048380;
	b=SFMybQr2Zgy79ju8SeDcTqjSD2fLOvU61noKV7OcZ5ep0A+peF4xjXyqk9SjoUToow5/
	 QslERS6Yv29tJf7F/NjQqf3mzy6SmZCFn/2ceJPqyG/jbI0D8CuSt2GnIN94Z8DqR/NX4
	 RTTo2jhA5r/YvUh2gEoAJ+KJu/nJtgOWXCmeO74gJlUa03pZ0QicRZwqnSNrzsgNjmRGd
	 E0Udnjz8DuACl7WvhdPvijLghNkuRYfK43ivQz/0jgf/kdQl0O2Bd7WRU6Nlq5qP0Ourk
	 LaX3OCofs2iITNCZWjYaROlVa7Tnres6d7KZj7OHxcn9sbhnfMaYukL4FdZqwwfwbdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
	b=F1bVR148KGSKWhg+8QYK8ocUtza27KeIx6ioi42JUBzAVUiqHFI+bLVSTu/V/J52QHtS
	 PfavsWxh1dYyq1Mn97TQxQcBMUs2MOrikjSbUOdBvoqSWmOzibOUe2SRQWg0Gc1kPb7Bo
	 tmkP9hUB0zuYqSyhfPjpcTmyFa+agIJHqxC/1aPVQN1hiQ7biTzsC7MVQPV6O3eNHcSPO
	 7O7IYmFDlTLivIU489SJGRuLeBx3l2DPtaL5GAd2PpNHD9/0dORHeW21Arjuhjyv+hC07
	 X+wfrLDZPt/MrXaoo8W5VZAlRN2DVYsEzKeoftFRvvolYr0OnR9ae480qI/o9N+qNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA31606A32F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD82S73702981
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H07Y5W0ejgBtS+/a87E9eX
	QyO7l4F6rCtOYRmoNnfkc=; b=d2CgJbJUylPkUXomlJD/DKMLavl5+HAv+9sLnE
	LDm++YHKwQ8/27BTsbPvVnFYqizD80tPbZRhkCBlSXVWT61s0KGd5Kuk2d2cpLrA
	kR0bIxV7FLbECZs9gT1+l+wFGCfe+4l0BhXFZHcIxg5GhgQoGnPE0UCBSHBPb5E3
	VTsq7mNcT8nLxrhVwJGITnY8XxKomq5AFKvnhn2QF7JLO+xYrmrLCmfgYxM0s4in
	FOPpf0wz8J0iF1htWKynHXoBqHOfCnNqduWXGfPK+ZFKRXb0/FLpG8szbSKRJI93
	CRnULyhXrRwOzjnXCUxJT3RRO9CiEVNwRBy9BnKcmUuSvX5w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygqvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:38 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so13656443eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048378; x=1796653178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=ItzaCNyIs4MAl3IniYXGJ9N9FkhallmcAnLRhcHkZBonajKTsKOPPe6UZ5k544Ob0L
         QDQzbpojiYAdx6d5qVE7XEPekKpGKlZtPpckyTY8l2VO+EpIj++O6j93JG3VsD1cBMRQ
         InTNnjFNxcKj6iOLnC/CJiEmDq0CHpexicwTTRFcCKEvgIJmkXtrmFaddR3eY1+VzVzZ
         UOrHUW6e7k8NMCgONrVsWEYgt7YXgw8T+QM+zNIRuaLQYXb0oB812Kw1s5U5BPCurb/y
         +RQJe656Hyvb3K3hH7wSrfj6oMTS+wBkMBpACQVIEh1fHxhn5wMCTx8ouJecEqDZqbwF
         C6cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048378; x=1796653178;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=cqBWOev1dcFj0JecnmgPxMMVFjyidN/A7Myuh98N9YSgqfW98iReo8pwBc7qxijoEy
         we4UoMx1i8Kay7owdwQOFkhNvdMOAo5qLieihUrcg6yXfD+6rYOCMfqKekMvALj129ZK
         Cayv+aqMQKdLefs/KiB7oKQoGivoxwrV/pAi4IU6sMxeBkWlRTLTRIY7Wn7TMWTYJ4d5
         19NmUKTSEIzcPxLvNN6poJ4UoUObynnI5hCFdY/PqJp8tv3NXqRpdmCz6NYbeMOL499O
         AJ7S7uN1V44dJJ8pq87rfazONxquzVQ1Mz6hJBn3u2MoLxkSVKizWr7K/cPX39NFRas8
         JwZQ==
X-Forwarded-Encrypted: i=1; AL+hErFt6BZPVerQL+5Sl1/s9DAB11UpDewp9+G+ndnCJI+U/7JR8uewI1ASFWDw0h++7mwFvczKivspU64r@vger.kernel.org
X-Gm-Message-State: APuU4Z+mZgAtk4H02nq8zaP7QrqEJkogAq4jVactjb6nmWdCfaAQdDHP
	+yYiPzUrDubvxHMzPPXXkSGW8iiIRZ44UezbmgHx5j0ZZYbM88nQOmOz4aXklx/jQKYQ5LUbhhh
	38HOaQgF8qbFfLUWg1BXrmBzPvSeLX0MqZMfutVyMCEZEppAmMiA8NagcdkFQXVZXKgrvgaC8XE
	CRCQ==
X-Gm-Gg: AZFdTZeXaE0+5y2xDTjcDoa782s4W9ImJqFsk0VOERKPTRqtNEdhsZ+v/LPpI3bovJB
	IWvN0IujeWYxIz1K8kdFl7V1A4mNxEP1WOqyLeqQDcbeYqiHxj2ZXFpurHwCRdUJr4i1dEp3mvq
	gTY6PggVOGFjXP9uHMAppPQamIta+ar1Zlnnqm5ttHNHHebXS77UdAN7dMmth6uKIJMVImr3K4r
	coK7c4Kzhc9Hy0I2zLvQBuJrk6uDCnIgT36d7VUERDD1tcGDUCHNQp2aLBggOSE/FKqqyi9kBRn
	qySncTOquoeYv27ZmxbpKjrA2GRVvl4YzaIGxWzBsR38gObyZsQmHGodBjxUxe3D1TyMtBrwn0S
	6QK6EqDmYaKlCqEwAWA4/UAJ0W/3iasl6Hr8ie3p++VLO9SjJcOXJh2s1gcS/4KuBoksVUcN2qA
	lmenbtKec/2i20bxONhXLqeuKqHGz2+ZKH
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901408eec.22.1796048378048;
        Mon, 30 Nov 2026 06:19:38 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901376eec.22.1796048377523;
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Mon, 30 Nov 2026 22:19:14 +0800
Message-ID: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX5mKnYzVZR188
 dA8ZA88PBNQYf+vchdOSTmdK5rv2kwWfPbtFeoCJfHAVLkcDPW/XaDozgHGMTck/QpkQ3q4z4Zp
 sY7JaHowmTNErRJ8ITozrtLgU6quz7p5+Od4NlstnibI8+oJTAX13t2pTOr39zhznI8a4+L54TO
 4pEv8166lt2tfT7q0erEkF3QYSBO6+nQ5TG8s5L3g0uJkDJy1RI/0C2OxRm47fSlCXUej+8nUkH
 BPEQg92TMmsJOSss8vG4fuBcWLwdW7x8oLOmFDX11SW8A4h8oENDXeM+mBfu/4Mn2so0rb0q9I6
 MyFI46R5H04rXS6J41wifTI/EnDxiImzwjUp4UzFZd7HAA+OZ+CPp4kzo5+Z/SxlTaL836OmhmS
 PwFRxs/5IqMCgOCZklngS8c/jnpgfhj6rSpkU96KAQ60x/P/Nip1ZhbamiF/DquJOZ+YxGbR/Yr
 NgcWjyOyTmcqWvuOG3w==
X-Proofpoint-ORIG-GUID: 5_CvYbqH-W3RCpZ2sg4Vb1Xb9ALFomgR
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d85fa cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX8nxbKwSeSWTy
 CS+a6z5HHtOiYTqruUh99LZ6CSI83V0MSYkQ+kdPpxNoGbT/blwe6jW1lzFK0FZb2CZgIa3vgg2
 AQwv9AAns40o0i9l0zcqC/TiW81NkRI=
X-Proofpoint-GUID: 5_CvYbqH-W3RCpZ2sg4Vb1Xb9ALFomgR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Dependencies:
- [PATCH 0/4] Fix the TraceNoC probe issue on QCOM platform
  https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

