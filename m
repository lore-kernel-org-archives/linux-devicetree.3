Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843576;
	b=YTuMD3PJpZBc+2+wXNJ/4rPg/lOh5yLuj/d4DScNfHtX2HY/yBIIa+xIaad8oWByxWOQ
	 A/L14cNjNht/0VDjXlymIc6dJ4SzmCJcF4sF60aWGPf4OgfRqspINirYplte3Sxz7p+uN
	 079XZPwmhE7MWGTYI9byde7pD4ma6Gd4v/DsjLov0bx9dxCaRC2eRZqm0RHOAcbqr6Y+J
	 ShMPOfdyu88VmnK0MKs+W/0Etu59FpmCs1bUHzryyosw6YQBAhElyt8Y8G2OYwxA3V6Bh
	 ufgfr9DiUUTINpT4sm+FBMOqKKIs3NQlu/6xoyeHSIPqTy85zCcIcq22GZeXGLZ9L7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
	b=b58P0u0AwvBkUfcIInk0xotkDca9FyOclR54cPZk6IGPhv4De7QyENl8jOwLnLvGeE5s
	 EFCtHRF/zcWdKbDWVoHy9wnK6r6NAvvnH3M9SdkDVq/6zok6av1mbFbPkZen8XvAtMAVk
	 o0/nU4esPmtLWtW9dPV+P/wbcOXT4aY1NFYysRLevgBXRpbTiuIw3Q2ysa/s5FcqmB2pN
	 5NgppUjyXdNymKbHNATJRjACadZwDuN9XI94yXvwVdwizqBmoaumNncyvQtJaRDM0NhVc
	 Hj5XukLh8n84eqCG+/kiCSaCvO+W8TC2wFoqYm6pxWPF286EaIkDkJYvMj19WNF0MxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5114A606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5114A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fsiai235149
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 19:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9CO
	L+vTJqvw=; b=FyPpBSC75zUseVsWJhPYZFOp+3s7vFekRVtMF4vVhp2AHG1nLCK
	CcLBE2WTzbkrmattIxNNEAUdxLfIFjoAhpkaxurwN7zgeB74OTfP7JyzucBHaGCZ
	xc72aIhR+ZqikeOBkFlJeoyf7t/M2XgjJzKVKnjaBFZXArZdq0bxQFHXhwpl3kll
	wYB4czw/IR2E3oWq0PrmRThvWIDkpT6SI6zSRjwHihqZGrmU3rwfgPOk6mtkCDUz
	mUkj8jQTDQbvU+RSuU1He/g2TE6bEzCklUBNHxd/TDbJb/4bmbR8KN5lruI55FsX
	kWBhKXbOqAUYRjw0QYh4aX9LOVGfy+k39Mg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqh9j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:12:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so1050491b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843574; x=1797448374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=i7mLZET1jzu2dQpjm6m+8+ty+44C+wpcR2vl+ILRJpaKkdadIldtDi3bxGpIzoz5UR
         lmUV4rhaMg8HiEbYPVvnK6AeeSOgM78zzBBVSlp0lkrf6Ma52lyoIh4hxcBQ6Xd4hb/S
         RKyN/paJj+1l5Edz3XpIw90lsqkx0HvmTvHIfvO90s5ADhMQH/AfYk/WejBoFRt2kvL3
         drAKeiO3GjNR0U1J32EXst9oTJRpKpfIgqSdZ0uJ9I2ZRbyRiM/6iXkJlkQSdTmRnODi
         Xjg8ASuvqWgkrDYgoKqaOIlcUiwZ//0mYSa8m27b6ctF3H9LaOCvpZmIzNX/rNmIpeDQ
         Mm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843574; x=1797448374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=g+nAfs20iUsaF+rXIBN7/TFTC9WOE0G1PT8GmHYdCTUr+t4BDOyoN+O9j9fy2q+GVh
         /Y6bUWNSB8zynYCp421xtKvdZOOvz8cdgnU46hktH8W9zHkehmNu0pHUyA1Y1G0PhDhT
         Oc6i62dphWdiFPfizDMWlKdoXKNmjamRlqBPwP9u3VcrTPFJI3Txj7qm8GKmAr5sSB4R
         Io8TOwAm/u22ZP9YBoZBUuookh6f6jyvhDeQAt/JLNjh7XlBTY5EWQbkh1u+HpMyGYP9
         p1zZ5TVfrFY9sQsnpNTmBeZ9ZrGnoBT3Z+EoswpPVYNf3EkKzlCoqlsRxLVlKrAOe0q5
         zXWQ==
X-Forwarded-Encrypted: i=1; AL+hErG+yvtOrVkz0xv3bW0m5DGOe5W04nCvvCoxCbv4uHNoXTX9273R78wIRIDlUHq7I4W9gcTWsbGvSnUD@vger.kernel.org
X-Gm-Message-State: AB4q+uFLeIwmS0W8V4GADz7T3iMBrYSik70Dzxv19XioaHl/zDzYE1wf
	K+y0HARvWX559MJM9DQgt3icBHXr6r72I0MsnyeOi81y1QIZHH4SBRj1ZIZnNrEagAjhRKQBGWD
	TQUjW86MoDUVGPV01hweYMqR1HSNCFjexDvoRE3R7L7H4LcPynorA3jOCtz5C6NmW
X-Gm-Gg: AZFdTZf1dXCmXwqD5hJjcPne3cJNMtC6/rO9uhaFFPwgJFSmAWIi/z8KTknXIAZnDDd
	SvK57m1r0F3z7HgjLUcf+QmwlfZkBuKfE1gPY0+0xgSC6WB9qTJ/otLjaH82V+Ae/ofA80YC3IE
	pSUwkOVD8C0HsbSmGmuduxAaDKJ2WXbn0Os/IHubQHA0iHq6183w39nBvDxVQsDy8NWwprJk8wv
	W8YJ/HDesFFo8juSdsIlvaxvvLRg39I1c9KdeEfZOl9bmCjBvA1YQVw3D4Nf7OxzQpT+6UVYiSm
	dSG8Gf2LMPJzXJ6EqNNtBtxdlluS6INk8Yqed9HEvnPcsOy9s6NhOFr6VACP+2ZMoDO0Rcc04Oe
	tyi0CIejVFZ6ESr5zibXIcFklZhjBMcEIiq2nivbNgmtG59oJ8cjjljtA9nNBgMMgH4M/USQLqa
	WamDrHA8eclUzTwzOpdsscTaaDflgdnt15bWpeIo2h3LgBbgdCUekOsckT
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526627b3a.51.1796843573706;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526602b3a.51.1796843573244;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm2320081b3a.32.2026.12.09.11.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:12:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:42:48 +0530
Message-ID: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19a836 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: oY0Kxx_P6EN6AQrVwaXhAgIl6bbIvaha
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXzGpx0wZdPOsL
 pUqRLhBiORtMyC0nJCS8EEiSE6EXbI1Bpp6dS8WK67/8ekO+VrAUDN/z6wmFg6dtl1StfHzO+2v
 s/OMa5Jf7aXtLnoDESgQ0q41/fN/aD4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX7R2xG0icl4uF
 mbw7xm6WA99HLHW3+rZ76AudDHvRhuPslsTW97uWFTEZmYVUmD9Kkwpefzs8eR+Ge+0jRDH1J5N
 wWyyXKCY8xCP8HDP0c5pseZvhxCqxXq/oRICj/adceJygPratPXapycRwK/lLOAMNsXldJmfegp
 YMXng5PY/VlniWjRJPAxl2T3UtxFJEsRJ9jn030gHHd808ozji9UPQatlz0fCOe5aa3vnVjKxJF
 go19LGHLiEsvoZ59QJ4v7IbwnMfDd8+IZ6smYUFR7gI3RLxD8QoRhH6jeSNrH5MElWNf3TdDDbe
 5JoarDL5+VLyyxO9SHolzKwfSyMPjy01Kf03BPx1e9RNZM6qbrACg1cqgnEkYeuGR57+2I4su6J
 +ITT4zxXf9NeuL85v5C1aRyIGWG19I7f1EloqQf9pP/66r5FYyvvg+cdm5VUQul6vuU5DY63VR1
 /OjE6DvCANPTgFSDjWQ==
X-Proofpoint-ORIG-GUID: oY0Kxx_P6EN6AQrVwaXhAgIl6bbIvaha
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072

Document the QUP GENI SPI controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 33eddb395a0a..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

