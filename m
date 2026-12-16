Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407339;
	b=B32rV05WZaoo8jtIF5299jEhfkt+pWr9MJAure8tauW0z8GWgUFmEFhsNt56BM9xHfKj
	 WHRfIyfe107jj6JEqogZ8+Rq8JRyXnd9Y4o9HBB5zQnQBO69JDdcBOrJ61ygUVpO0UvAI
	 LEmhm5xi1leG6LOFaWNKE6xSqRnULtj88PhXZQ4ShHa+X5P/ZSSMrG5QiQnPWpLEtfnfr
	 HZ9mJPgE9Ef+IWCMUNH1ICcR1XHlXjhW1EHf71rUZ+ub2A9y37u7lnomv1gtBy49Sjko5
	 4DXC19tDc0Wjf2Rc99pFNWfxkqP2JfL5YvYZwSf9ZGeFEqEz/D/btnpXkyjYJ+j/EVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
	b=CxXaiqQOr6gdfKCUBYIN3apUFBiXTSeB7tMoPoBF/dFy8neB76YN8wUdY2ZkVSaCUNC9
	 a+5iA8PPgwnZShNMHGEQ1RFSOpsf2yyb++w4QO3an280KgHy9vSQ2Pve9kEKzwevmHKIr
	 UPO3O3CysJ0hnAcPc4o+dyZQQKRs76IOOQoZ9mYj2AHLOPjbXNarey/dJs6x3XKEKrF45
	 4kti+izswgykwAsTNwgnB6q2LktLID1YKSKf+UyA278KAV58IWRi8Ctz/Cc9aUPnAT50I
	 VFRqO6raUz193//ChUAx5B7n8TigPKZjc6hgf7SGKCTQDd1D0vdaeMlpersDFXqkENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EF7606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EF7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23xUN732721
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50g
	sagVXeVM=; b=c6visyFU2gQPxqjITK3gPreP+4ciaFstGgpdXzEWu2Xe4N6GScz
	tM4AXd1ldt8tYgyCdC95vxetCuzAHQIklbSiEuhCtBbeaWgaV+2LROs8zhBaqT+S
	XdJP0q/HDc5mMgf8bBea8RtZ2wuux2miO5n2KHkeshcUPE/Si0VLPuYU1y1BtVmh
	Gjor53ZMHwqNi5QwK+0iC5ht7U0ntUtdtwMb+2vd2dfzG+5KlwKol2aYCktK2cqs
	VCzHhs/tyZ0y1FlBrUSJVdvf+vlthflM4xp7DiQ17+rN1DT7AHIE08g/S1WVIVII
	yOAffQkWh8+dxxu+gPX/27My0cv5EDS/gFQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh7bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f01caa8ab9so3070335ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407337; x=1798012137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=E34CJHiFnwWOtcZOCBLk8Zlt8ZvltN1bR1YnPUQmhv4/wrhPpqGVQRrb9zf/lgsKv7
         VO8P5q5TcP3ELEDtoTrnI6ws+OR5A5GuuRD58Y8bUXYUerMbnPoVCwCGMbdLwuspqJUK
         ZUpr33YpOnvKFqZ5ecYVELUOeXQ6UKd+ce59TGqjaKZmboGjzlAAflhiBMABU11YadoS
         GLmXrZ1MVl87/ADneKCJojWEaP88DESdRzd34/AF5zvsHSl3p0/j3l31b4n6oKf5vdTd
         vevbbLbxouMeBSGY0h3jiBwj3bkxfNnzX+1vZWGCBLbQE3VFQF/IJl+JiMlZOe2EHfWf
         0VBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407337; x=1798012137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=0daHpPnOuGBwckGiI+vLIsq1WcSnllqwiPDaxUoDtq8R583VH8SEGy+FPoq3Fb5tgH
         jQqynPpmR9iFA7oE80kD41EVq0tA2ZvL3PzKrTS3Qc5uQ0Z6OnKGrcvlarGhORNLyUH5
         H0t2HwoQH+5SNLgl70+VgRr4XptpomWXc4gYatJAPY6FuwXk4yQcIEfnrbC/MkrNpbeH
         uyEffa/nZOmfbmIRPCDV9TavYDBvizDa9pYevWKjwAYYtgVG6SKSnrU0mYo9Mp3j00GB
         LXTq12mhIzEAj+e+9l8eIEjvGeRLdbx/MXsjXA/KvpjNwGkcyEOjA6WzFMp3jp8oHO6d
         RlHw==
X-Forwarded-Encrypted: i=1; AL+hErEZ+7faMxKKstV1miVZs3PI1G430YPwWYgn1WQtxZMYDO+qpWWyeBB0qLdpLOCRkC4//yr30OIpN9i9@vger.kernel.org
X-Gm-Message-State: AB4q+uExE87xdz5n946xafgmFPQYGGiSbt1LElfPzsJ2kkyyHH9IbUMm
	U/IE1zQG980Fgbx4LKTU/qP8sQyE5TN3Q/Moxamse9B45Ny9F4fVF7ba8ja2WiaRjnqpvMtF1lk
	vQ+IovFwSe0cBw7qgsD8Ml9lCUYpeny246XeMtXj7ASjnBzECCoXHVUe0fqPr4hGg
X-Gm-Gg: AZFdTZcHumh3TCUN13XV/NA7rlWBl2oXg746Y0ZzmM2tygKZSchQixjZwNraKo3HEK6
	D27LdDQr3r4MFDjIXUlvxSNlpuMlLJHgZq0atXnVBJKpUTfxz2/TLAjdbAjXnmX+OQtwpFLMwzn
	fN3d8SW55wwJzsL1uuE+fb4uWcfzPfbfvz1fIIOCsylcWLEEn/ePtTIn7vIxwcRHwFkZj4t88iv
	buzhAFx/zq/zzCazwCR7cGRk0QnDogFOlPS9FydvIQY4WXxmZDH8R35/hCR5t19ND6C0yplGUfC
	+Lr9tRq2T/zyeFbOKQroLhiKrlvdHIP4/cFY6uCsta03PfNbH+awCpdtU/83VBgNYmDf8lyD9i/
	/LuqK0sIFptGkXrv3txu9zW+oRG/ebdTuJWgj1dZZrHdmn+Cif32ZlT08uW3GtJ/K+xtJqDFAm4
	lpZwcD1v8CKx3ACEo2+nFJADsqkryNlu7uMhEu3zogs3+K440smNH7bYA5lVXmDs0A7accNVLkS
	tOZEA==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084245ad.1.1797407336825;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084085ad.1.1797407336340;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm38129415ad.49.2026.12.15.23.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P SoC
Date: Wed, 16 Dec 2026 13:18:48 +0530
Message-Id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: 1e8CdL1rDiywo-xrZnQZpWa586rVHLpT
X-Proofpoint-ORIG-GUID: 1e8CdL1rDiywo-xrZnQZpWa586rVHLpT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXxzZX8n+MY13R
 t0NPoxtwhdQz5sEFT5b2PF67gr/00vaFbmwpRfl56TbneFDrDFR0fI3I2Y2S49TuJpXv5nDaK1Y
 Ii0N0CqQ0OdmpgUyKmlow2Xh//0WU8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/rERCwR985PK
 VTkyZJUvaFVkOAuyXdIrrHaLZGz3/N1T+wKyX9Dlmj1b5UJ1Rpt8D4V9jD0/g6nHiOwJ42Enlhh
 TzTL351YdAlqukZtrah6vL0vKOgPYqyFw5Sfxb2FhCiGnqRXPk9RDq/ZgAJs4LverSrSaB27jTw
 t5ix8zkscWxbxv4nuFr44OxHRsmsxo6ZSf4tdCvMKnE7xzZe1YS16x4an8oeXf4l4s+FXbVc2bJ
 XHoJ+QgWTdv432kYGrgnAOukn6QDLOPS+Z4QsLWGwMCCIbHZniJ6rVG41xbCmV6l9viuecG/zIp
 KymYkBVyZkGb/Xtmkn+6t1b/wLNQaESv4XNBhToIi/jVz7rqi1vFrJdtwbGnp4KhQB/o2aroXj/
 yfNPuSaWm5EA/uHhkCfxlkwktGHrmMuUKA3lORMGIhgRvDZDTpMI/sDUakVtMIFtyC4Sfo22eX5
 ttotvmbU+cbEZ8rxxcg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224269 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QnjJ4k82wJKekNlt-_UA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 .../devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index cbad726163e3..e00f89c333d6 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -20,11 +20,13 @@ properties:
           - qcom,sa8255p-geni-debug-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-uart
               - qcom,sa8787p-geni-uart
               - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-debug-uart
               - qcom,sa8787p-geni-debug-uart
               - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

