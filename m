Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407278;
	b=V6VZ+fgBt3KHSsV6CNN5sqvDBuOvB+eMxdL7Rp4fyt8vavHofOorpKdxves9WfQ8NVoE
	 rXnZUISdcM5PBn+N7ZAlC7q4sL/lnBprNHF8YO6oLFypp8qlWG0GldceoL2pPx3bIJhHF
	 jhIq+2LbGCMs2IGAihip96mA1797j3pVc1gj3kJvqnk0etc+24xzynkjqhif0yAm039sG
	 7AtwQaVfC84noYK5Kq/PG8AUD8vMS2GPmNtji3iNtP/U/a9qTSZbyncpytp1AYMEdB8cm
	 kAYv3cHZWEfc3NgZ4VxeAfDELJZ2Im3VANGdcDnZ3D4akg6M3vNSplQgKnCvEDk2qkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
	b=aiNVQJiffo96C7wI/K7bJ4x0RczlXYVveKg+1H7MTIJdwBCrGkY5LxyID9Pt+z/RpPif
	 qHF8MIknf5K/m4sngMR/QC33ab1bNxcC4UTTISdQ/NQ5r5mHzSFhjg41ooRgCq6MpEuIs
	 9/je3M6NNax/Cy3eDJd4JNpobfQ3dXcrFCb417NFxSe/uhkt1kOKmEs1dn/OVrvQ3Yfen
	 K+IcOMy5Ku50oF4ex1PpUZJPCWcTowPv/reZsvTnxARAntpnvLawrq4ehps/COYUxyUFl
	 ksMxTq5Mq1DMMjZwb+lawavTlL5SFjULf+48ZfYlyLiM38aozb4nSkI+yd2d0I3ZO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GSrVYGMu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpBZ+49W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DC4606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GSrVYGMu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpBZ+49W
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG28ndC2095458
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v7QmHzzQIYi
	K5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=; b=GSrVYGMu0YBHCmH9erwlUTtpn0R
	adgKdnF+6AIAHMe8v8rWo9xYZOy37e5wbdqpB84OFv72EuA/eE9x0BZ+SoiD6YZw
	6oBkyOA3VQMVaypELG5eWf1uh1H90kK2LMGkCNq8tdzzDzKtYizyxQqmtO70wUvj
	gubomtKlZPWpScfOfTL8z7V1rSoMIE3Oc/N4l73GJfUm5paQm/KVQB4OV7gRxKhm
	6jrWTmiBNkiJJs6gU+2l/f/1m6boWvprwe+93gaMUbOn2K0MOvcko/Ez4eJ1xYmX
	FbMAEYlN2zeo8sHFJztBg0vQMbZFQutpK0Q3sFYXlrzC0+n9Z0xHhUt31QA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4b8t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb53f8aab8so50498a12.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407276; x=1798012076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
        b=EpBZ+49WvC3DvGx89RIAN39ZKTALh0CNyEhBiWoN1RnpxYCzcP0bkszJPlUVayOdOC
         LSDQt0m/gb+9hxAtLDeKMY5m0nWn9JKaRRHMHqlMHZb2jOfzzoXtbCYqdTw3RzxBkowB
         o34lYCiS+XmJ2uX965p0LZafahfUNy5lZ/5OlgFgRXwsLpD3cHVXx1RJlcKxfypQKXAa
         398gBMRei661Vc5iugPSve5G2Lv+k550aYPADiAi0mo4UsAeAvPrK9XpD5GdvCOfJfnn
         Rf7SCaoCFX/r+lNKS97bqvT22D9l6HRnIf0UcZ+c9UhtPJ8pDfHrnL3vsB7y8SeLIMZx
         d2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407276; x=1798012076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
        b=R6Jz+5XzBtMTYA3iUKPxq4WI6e35q7LmWTQd0Gsecy9FS3I+Q6TCRvJXCmqgUbS04H
         KiqUAIyq9WD42BXmmr1qLmF6mqtyFhcA7pCQGdP8sEcsgAPpJB1JmFthMTlXNrUKHF0B
         B7XHGcx+giNC+XLHut2l8w+hMPyf4mi69zMz5ArBh3ZRxXchTGuqSsIqU9G6giClF+N3
         4HYT3gkDl3q5tfoWTpvm0WLKxu57seQZkKBzjfdtvaIm+Q65tOyDF0CD43aUOJ7l29RC
         Ep6376Nnd07m7I79Qp8br7iWvheAovpke+riYq2d6PHXRmf1DDnIu708ksQRNnK1Xgex
         0Nkg==
X-Forwarded-Encrypted: i=1; AL+hErGTKapv+RUaIQCz0sdStKxvUXtnXMZXMS1PMKMyusYTuSLUyH3XTEsbnnPprmWj+flrjdaG67foVB/s@vger.kernel.org
X-Gm-Message-State: AB4q+uFy29bPmgHaIttdf9KYa1c9LYXldr83xz21L0GBUXOD/7hNQaO2
	pOCXthYc3yDtvbNlVc9oycdS8EH5zwwiezHOGmN+5R/UL4Iv6Te+sWTNv8VZhsGlBvfWFw/dRDL
	GbEliWGAFPmHJJH/HQ8gplQWhxMavqsjvmJHTxkj8MvTynP8T9IcqFNeNPmDViHHZ
X-Gm-Gg: AZFdTZe+/dlb9falNl8OXm/PDCU9ey3JPR3LjZnC2SGnx01XyJXqxj07yX1hI2Bxc20
	TzULj+QQSxKIjts6kZ+Bwp6HuEInU98YYhTCr71HN3n7co0lZLlI1TSQJSRLwsc+raOPEuR/tNR
	y0F623GqNNxQcFLl+Hzy50SjY5XDmm+UH8U16Qn+kpxzdObS6ENs4yG40PLtYgb5sFLuIZLxq1B
	yOUfeTttForq/Y9PSV8nc6UlAkSyAfkkxGrNp5k7U6Ud3LnYPhDczHLJlEMkO8ZX+SsNhYaO4+H
	1kUcVuXn46LgD8Rw+0c9WiTB9z5FRMxOrvC9i5puA+0mOtmI6w+7zpQluvhq0fxyx/uUpwEzlSY
	9V9wzkOZWHaSbo0XU/3fwLTkD6yQB/isrJY+gEvjzUkwAOyAFoMJlhPZPOoXEnVd48c3GFxDziN
	HcO2oVYUCbMxBBILL/KdTQzIbmI/EVeFhjjxJ/5eXWXsz2IfsDU3JuRAOpvR2IIT5/fELQ67tQ7
	0NJ6g==
X-Received: by 2002:a17:903:1b4e:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f51f201d60mr27589215ad.0.1797407276182;
        Tue, 15 Dec 2026 23:47:56 -0800 (PST)
X-Received: by 2002:a17:903:1b4e:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f51f201d60mr27588875ad.0.1797407275679;
        Tue, 15 Dec 2026 23:47:55 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:47:55 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 1/2] dt-bindings: firmware: qcom,scm: Allow memory-region on QCS8300
Date: Wed, 16 Dec 2026 13:17:42 +0530
Message-Id: <afef11834781a61e4492ff870be4633f623c8c92.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXw0Ud7nNcIpg4
 Xn/JIXScMr1GhZ+7sxikAOvqEinuqRXxRsUewVKNb1ITFK+/ttzBNdVget0/3pAkB3NeHWaw8DS
 mNrS6hYdEhHPom+TU7abyrJgMlz0GwY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX5yOCdEN7vbz3
 4dbwDs3NFCTFtAqcikCaipDuZZpZbuGR41vAi95xY1pat/kJuBQb9QdlllWJ9cm+gVrqsmEAQEv
 09njU5rey+Rz7cOr3cqXqWYUSB37I3xDNyLaVzVJl4OZ1+JPWvg/vjz8RYaeye9xNn7RD7rYHYL
 BI5FxTCYwzl48EK9fLHEGjWUXHYy2S+TkrhVoP2LeXCt8CMhFMAKhKf6mQ5S8mz5srEgkJ0WXxX
 Kv+xvnaagI4bmaAJmzehHjfP6h9BbELHA5a2/gmlLoOHwME1FQ77x0v7h6R22CmY7xgKwrhxsKr
 Uuw4VrAJmar6vQ1uR7pM/SPq/EwdE2i2LOtJBbQ7VHSJvRJYD6tEwy0X4PJlBJdYmVb2C1RxBWK
 bxd9cmCJPgKm1poEijdsUc+Xpt9WA/t9lse9Y0vhf+ZMR+Bh7Zd8vHlc0E3TfN3am1rHiCPZVW1
 7ju/oh4i7glU7vOTDJQ==
X-Proofpoint-ORIG-GUID: Aj2fEx20mbfIjcvvvBiNgd6gZmU5_28L
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b22422c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=GU0-10KkNdabXtDgNSsA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: Aj2fEx20mbfIjcvvvBiNgd6gZmU5_28L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

On the Monaco GearVM variant, the firmware reserves a memory region for
the shared memory bridge to TrustZone, and the SCM device needs to be
pointed at it.

Allow memory-region for qcom,scm-qcs8300 as well.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index c77210732802..bbb223ddfc4d 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -245,6 +245,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,scm-qcs8300
                 - qcom,scm-sa8255p
                 - qcom,scm-sa8775p
     then:
-- 
2.34.1

