Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871744;
	b=uJ8sb6xdwbydjFf0c6WbtwHJyfTJuQecLe70coCYI61BT2HJsgccsGbBoFF4CGiWpqdj
	 J+ZtEGW72Hik+mu5t5zQsa5q0g6VhVsmVKyWzHPAjIu62TjE/5OI5iZWbvoQgZCrLIE4z
	 p8Cxky487Sc5zT7Zay2S8w/yemFXU9SuOCfijKCZAUjBxL+cAmRK95DOx+xtdKWMFNIjN
	 x98nJjS8rrt25l56R3bm8ZnNHFPTxFEnsX7/8/R4AKTiaKEbskJHTGTxO3MIAEWM7iA/M
	 WbkhJfRyzmf+lAJXruBvvTe6PnT/3SK0VCroLijd98Lgpx7iwrgB2/xnjZ2SOrZxjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
	b=gxCg9yTE30LknTLqtuDvKi9GiAgQvwbP9PPwPmC176NIvcoiDfT2qkM9z9gITFTaDPZH
	 vv/B90jSJDGkayWpGMcPDWKK69AMbby3Dmcxxz6HELPC5oKpwiDb1w9G+zELAL9MfAoH3
	 ppBKMaTZA/SatNq24a28nPXhK+6ASbUfvKcJKGl+GAKvJ3M9XNFJg3rcvBRXlOMqYzTqF
	 gJlka03QDEb9zwzTqsw58xygKiv0viU0ig1/omokjCg/2uF5dzO1ZdDXepXya8dh4kE+F
	 0BtHkI+Ny3BloDV7n7zy3q8ADz61YRfFtxGVBwDUe9LN8FirLYwNtiZcIwp1LTGJ5Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEVxQodE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7D9606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7D9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEVxQodE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQbTO3455400
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=; b=pf1zPDgAlIq4y+L4
	2MmeYimC5UcLWaXCGekiPZaTeK2reTTApPWaG3I29fk122cFXu8N+E4ZEZHxdSA2
	6QE10YdH5T4p2S7fERkxG4eFqruWAUAmNYR9t8Vd7/5IgCano2PjXusJszjw47IL
	TWWGCZwFnWYv6IJsJjnuHDPmQKhtxRdjfMRaV9FtoqtrT5ICk6ufbxD8oX3idIZo
	Ox3xf0e6kb4aQAM31nEjV+CuaawBrcIww0DzBj2ZEzFSZpwfEo2f1u0NtXtsDMMA
	b/beogPqBDqjtbKTBJihdPaggWaw5HB/4W0KXKiVYPHkXEhylLzDFsOoyCqgQ3b8
	X/GJCQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jt1k1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f56acfa90eso34130515ad.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871743; x=1798476543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=VEVxQodESWiy7HqeoAf/95CK17qvV4XPcJkmseBRgoVaBYVD/sNTorXjuKeULQ+w0i
         qBve/zOkbUoI/oglzGE1vfoy8x3jpr1vPvLyOjKbUtMkmuDSie/rhc/fHvN8BrVeqLH/
         psTrWKAFJjBytHF7Y4dri3/fLCi/NrpF0nmWIrtfb+ITj1Gzglqco569h3EmW7K8EfCX
         ng6UWetzgK2c+mCnOolx/pq7Bwp3sPpVFnt7c7BNYtQskQ7mW9ESdNsSXvvzuhNqJj1Q
         54nMAgS3lrp0+GVY1OUWdMqEtkn0K7DiEfHOy+Doy96I4NGURySXzF7FJh0Rou7ucT+C
         E8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871743; x=1798476543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=EUTwuLKqw1e4agCIPwg1Yb8Gp/0N8Y+T51Tn0R1VIPlpjdGxXkVLxxf4nIlRtlmHqx
         Dlv7zI0UAP0d1SWLGZwBuQWxqKIonyeW1BkNCMQOAk9O87Nw2O+ouz37LlsO/Emz5Em1
         W/Nd6bDYMJfx+/CNLQRIb8tGvDO1K/lUYqT/OfSD5ME4+rROdT0Z8650Rxjv9H+HoBYt
         cRdCFHsoJv00KSRgBGeYN73z/RS7gu8TPjapzSBpFdmDWS+KIqtx3zne81/on9Qo2joE
         jEmXoU6T/+Peqzj/lPmYyVGZp+33mmIcteahe9Fh37X0A1mjla867Baxe6/b8UG9sSUC
         qIOQ==
X-Forwarded-Encrypted: i=1; AL+hErHlCfQ4rRUqmyYjYcStBM8yMWEwZFQu/5eg49NjjOj9sfM8OEo8gfLlqxKy84sABjpUNognCb2RIhfp@vger.kernel.org
X-Gm-Message-State: AB4q+uFp3ZZvvp5Ogj7C6N0Gw1XsZfOBTY9qkXKie2ZL7L/vh21mSr4m
	10W0DNL9h+qTGCJMPWHlqsKoSVsb/2q30NgDQQo2QrJqH17u4MMWQs8OhxRiTVZNZooStpfXViL
	UvUIsEpcvzDOmbfXwayHti8p3Qb/tF9Xg0lQ8NwMBGKj13mkLz/axC5mCjWTpmnqy
X-Gm-Gg: AZFdTZej+0g/wSP0xN9YkDj87012PQu4MEXqJmJCinwtJGCWkp2a6dc7MuVGil6XBff
	I2EEIv6GO7QN1jbzGN5/wVMjKIXJyUYEaZPmzFM9CuYrDJFmL5DsMy6tpF+0BceR9bB4WMlpsKn
	Fg4Un8+j3whouIImaMXgBGaFlnzbLBFWJggO4rIVsIWUf/cmBo9Sx5AFskddaDE7vpFSt5bZvDl
	aLolcmubxCTnDMNwuNfZLqmuxoYHSuEVSW3OWOaYOf9rjXIgfsxcw4FILUaw2QjzSlZiec50jXL
	0e14Dry6LYf5mb2++6CgxOeNsEmpE3MlSZkReVrXiT6LX70lhf90LaDlLKlP6/CZNJ2ff2wHbl/
	bI5tqs4Ri2eFP828oiqZFyr1HToVL9gCTNPkaLbXjMTKRESz7CgHbb9ciftpK0XlDuiHXLrJjP6
	7qVDlD1j6z+yTcYlMrsA==
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252565ad.30.1797871742541;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252245ad.30.1797871742045;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:01 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:42 +0530
Subject: [PATCH v6 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-2-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1662;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=fVeQroN+SUIPXm5vMLcknVNUIDsZJe9aS+bo9KZ4Zfg=;
 b=4qPTKXvs9Gh8h7q6qZ2zbCbnhLN0/2rj7/tI6LExn2e+2V4aslZcLimiv2hvh3d6bT+1F7+51
 1D7oYyd/lCuC+erXuAYCJC3DIr0ltKKgVjW/gWCEqVFOxPHUll7jqIv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: i9nBqY3NABl8ScMLvpS5b3SepjeeZ8KF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX9PjU6q7mVWnP
 WM2ab+lF14ZSJM2dKVXQdD26UBQ2uYNvQHVLY8Ae0OP8kqww0LkCOz6DNgwPcR4t79DvqeZR32Z
 /qA1AR1caSTltL8mZDA8uTTi3xrcy0Y=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29587f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: i9nBqY3NABl8ScMLvpS5b3SepjeeZ8KF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfXxO6oy/Msoo/Y
 K8ihBGmimr0UWwE6P/372Aw/qaNBz2BxoIX/DC18ZpStsYvk9kf7QNJtHRs6c+62LtNH0lYhga5
 OdImyn2KcUjE6/BOo2aj2XRQNbgQ4zB7MvEfwG6h4UYZwwM27MhwFPGbyUIgVDcqlBnA1nzYh7Z
 mDeRRm6B+3X1wxCXEVICsXYfsDFc9+OxcxkEE0p0HHQAeVCeVDGAE/SeN4C4S5G6P34G2L7f6w6
 hCBW6os3wt60ZZQalloyX7udV72yYeKhPTVu8jtcA73V2SDVc2yh1NZzUktqUP+2/bKvMMN4BEj
 3eulq7iPRD8SBPzBryHL5mgptBbs6O7cUfbrOQ8FA0Hgcy5s3ItzrB9RjQsfa5RidjFhOWnpvI9
 NLiRgF60dP94nGxtFt0dgRzK6BfMbR6HH8m3RH/R1pqePTuaRtQB44tqHu5Dsitl9Aeu3Aa/Arn
 3IOWkdcnU4c99nPZc4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,9 +35,9 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8

-- 
2.43.0

