Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164589;
	b=ZtuL4FgsrM/CnUVq+iqWOmmopacQcxd85VbbRcJh0fKT9FsYHO+dEmMLWP4Q32lmIvpx
	 2BpyzqJqUoOytXGbgDPFfA61E4TiXtVCEXfHon0no7kT6Vbq8dLmhm/37YB5TPBU9gWAG
	 Skkud1UIwcnNzukXK1gqFwHCslRJnL1LvjoBAu8NG8CiWYyNEm0E1N6th2xJ3g5Ikl5Qf
	 JJaVhalD3+2/sXteJoc9H5AT1m56OR01YLmMYJs3y7WFkL1+kbZ2JWWcOjGVuZ17px1gY
	 1rjLesgRHJrijDRgrM2/h1KjSE8z3ab83VtpvVFlrB7oBEyqdrKUYGdZW5e6VMZ6C2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
	b=Wi47w3yKXF/C5kYtX3+qNawXz2vUlgPTJLD7RlBjNx0gh8NZO9e4hzUPtBxfgxCGkrmc
	 VJexex4fdK9v2wfCQ5LcOd34FtupL4d+F+LPz+vn0gozbkGgVjcUl3vXbMaV8W5LHO2u7
	 4+xmfpZlQFSHyH24IMo/Me6NlAxl+/GBgwnNxtmx5EaAo50GPmmCbfTjpPwfg8VZh4tN0
	 bjyvsdRw+RKzxJEl1ilheNCBKbn8RnsRDxtbbXOXb82/6EAzcFfPM/xU2Agwpmv0qhet4
	 qJhZC/EipeWALe9nZwO4LxckdisEJLYY4YcnhaSTf2ERN6By/8NsPvq7AU7ilBEqd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF8606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0S2Sn1039137
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Zt2hWSSoj8aTbPKwBao9Ic
	Ezc0o6r/2RwALNUaQDSlg=; b=nUUAX4rjWcw5scqvhLQVY/oT5hQHuIZzDM0ZDy
	kmDV/4ljGnJ94mt3pdB7IfUIrMrFdbh7/cSFFQuGjXAbn4n8ry+vl+BQzgSUSxJH
	cIykOzsI1UJjZy1W725isAwuSOBohQn6Yh8X8vouY1z+qF7ZU6+q5gp+TQwMBWLt
	bll9nCQniANsItcLdGcztR6cYE3IJXACMWiyHXbYQrObf/kzjJC3QqbflFOAGazb
	xRvTINNb7L5ASayz9SHpXXMfIBNv2zcj5I/Hh2pxQ1lOh/ZU/ndpE5k8Wt7OoQXS
	L/9/rnoAygm3o4X09kErBvkfooCuY3yrwesM5k/+pABrknwQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rpsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso623457eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 18:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164587; x=1798769387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=SPGuDB87ryAVt9OoHAZ3B0oQPAK0k2TF25wZ3SQIKqDvYRDuxcXOrK4F+gJLhilm5L
         DmQIrtBkTMR9UYopAQsQ3cskZeS1A8DyREO63AMZHqaw9HTXUBzAJPYidNaEQC11yTOD
         vNiKhFvO59ZhdNKp62qjQ78emFKxIw9LFf3vwQ4LpBHpNUNHs/kKkw2YGwaIK44V+iL7
         saNvAU5zpE00cNtVrtxi/nI9kKEhe0nos3yMnKwPqEFpfU211Rof0MaRFENinLh4BujU
         Io3uwe9pMvSXOAYju9wjr+J/U5iF/aSSsLqcP4sr6k2VymhOtRSlIb3M8FSOKOrY1Ydc
         OI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164587; x=1798769387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=u+9EcX707j7F2zgLktx0NDtx/EyGm8gkGV4PPlYFD9g/UobS2c6TuIoysBoe2KVCq1
         89AaCmfXsXHrYf+09wMcCWW0rsvdmuAeR0Nnz1q1lS61iG2pMYPdVb//mZOnshZGSn9r
         UVlPg/5ekEvGuIAhFImyZYrUX2OiBUz/tQ73TKDfjVfXmxu57XCpgCgxTIGUZ1eYlSM8
         5h0Hu475Zkkn3Wlhq42kqckffY1zqTX8nkI3l6xfaQEBlHqB+tTdZsx/9UDGCcZriVTh
         n9INUNs8QIveiGkYF5E2YmAVZJ5c8FMlTwBXkvYbc8kTYhlzIiWf2X5RcgGN6yJrUvN+
         HZww==
X-Forwarded-Encrypted: i=1; AL+hErFLNy+iztxiwhXOE9ZtehGRvP0tPEckaHm1M3QTTLqoqn3nIqUPT8XsI69V7qabwibz8qN2cn94MyTe@vger.kernel.org
X-Gm-Message-State: AB4q+uE4uoGn205935UgY9KgZ/F09LUAKcWP+p+rJRwQF51xJY9+txIj
	4qN4RJOhNUfjJKYGaW32LVfJc4udFzfPKdet2LRAt/XfNu3yaZYBCff8i1l1Qg/9LI4Gm2dVhVU
	lH66dEReMoSrIsF9wlcG1IH0OfavUlV9rZDAHe/tIvfuPQCJSHbG06e1dlLKZS2cp4nMSg608
X-Gm-Gg: AZFdTZeALLkDiJJp2tLbGAoT57SUNfaIUKBm+e54SOnoSLbt7/r//amlc34VVpGyF0X
	pG9kW1XaIIBcAOvPn7TwDgoW/GB/C41GLEiUJ2DNRcIjrY1EKpPNVTB4DPioMrmem5EGHA+fDeh
	Z5ZFZB91Wv2nOSIwDO4BA3XtMwQuBNpaYSf44BmhcNQ1XXzisrQLqOysg8VYS+m6ZGP6OkMTJ0R
	WZG+Xs8Cwz2JeV2h5pile3o4jzB214ELXcfqR1w0HEZ03Dr78RoE5NQ68Krm2vmb1WbbuyU/wIl
	yq4VSpHmyHhsnisCXgDzT1+kvS2iEQ61xt1Ev42N6t7AFjit35XFPPJB9auabg2JwiH+cN8pd4z
	9gtCFqpyHQoDXTVHoza4k9Hts8Rppz5WIHTUgOiBT5b897T/NGuwmpCVOjMobFmDUYDzpnFJQbD
	nk3tdb9n+JlJTQrf8=
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559622eec.14.1798164586790;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559572eec.14.1798164586018;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:45 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 10:09:38 +0800
Message-Id: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGLQLWsC/4XPTW7CMBAF4Ksgr2vkGf8k6ar3qLpw7AkYFRzsJ
 GqFcnds2JZmM9KTZr6nubFMKVBm77sbS7SEHOKlBP22Y+5oLwfiwZfMUKABRMWvzhrdad5PPM/
 jGNPEEQbrAJT2wrJyOCYaws8D/fx65jz3J3JTlerGMeQppt9H6wJ179+CBbjgVkjyHQnhBvMRc
 95fZ/vt4vm8L4PVngW3JSxS4xCgcb01jX4hyW1JFkl1rVQ9gidyLyS1Lan6XSupNQaFbPwf0rq
 ud3HNLUarAQAA
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=2680;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=uzQrrxymc+pglktZ5jg2eDuj/vSg0W+k+qry/vaJCo8=;
 b=jZaSpJw0c3tVCOX1ysIbx4Po5rHfQz7B2XIOKX+BPHaTkRydsxapwEd35GIOMfIMyfXXupJbU
 4q0LYvX/B2BDHjSF8xSbUcTlrtG9w76MVBqOMGAu7ToxMt496KmBz2+
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: XMKi_5URnBzOY5-_O4DqW9dMYVrGRCHv
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2dd06b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX8NgxajNwxSYN
 Som1d5TMNm9NoMG+wzTMaSMpyY5NJSpQPBYNycvjvT0VNOft/az2/j7N7TsT2I8hSrDYyn3Y4ka
 QE0kUwsYzw/5L9aA/I99lAoP2S5rVb8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX3AKc2WqcmfUm
 7AZwBP1Km+9bF+/D3LJQ/DYVgd3tHUNrv0uslW2jUANO7XoL4Ztv43alSEYPbdO1kZbUmRM91Q/
 j8epRK1arChutFdX01sEQ130RAcxKSy3iaqzfLPG+ivJr+6m+L2ccUAPV9ysOTW6D9WtFwsbgcY
 jcgcisDVm5y4sMfRteJpk+O4iWJWpIAiVAO3r9uqjoJfq/4x6HDupfToOcn6kUDAQzBKP84l+jb
 4ZQLXQQEbQqgBKbm0oLOhKISKSqX8fDNenpJJZ9TC7rdNaVbViMKjhsVYVtrFGJGUeLjc1U8zu2
 5iONVhZ1635VBh0oNJmp1GBqGLKIn6a5gExrpP4zLYgiBZHrMG8KNDOz/teHEfq/cpX1OV4I5h7
 elLtOYreaf45JgtQ4oRCRg+eBsEQGNK+OzAweBzoCZSb8cwXukM13khWAwHKkMpkqWktEMrvgV6
 76qXJ93gPSgx2uNdAqg==
X-Proofpoint-GUID: XMKi_5URnBzOY5-_O4DqW9dMYVrGRCHv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Changes in v5:
- dt-binding: fix subject prefix to include "Bluetooth:"
- Link to v4: https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com

Changes in v4:
- dt-binding: remove firmware-name from example (driver auto-selects NVM by board ID)
- btqca: read board ID for QCA6595 only when needed for NVM name selection
- Link to v3: https://lore.kernel.org/r/20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com

Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)
- Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      Bluetooth: dt-bindings: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 12 +++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 ++++++++++++-
 4 files changed, 75 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

