Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091759;
	b=mASpIXC07+3aW8Bgav5p5t/D7ix9exGh/BwCV3TzgGozVTqEdjVQ0lGhKZsWtujO6Qar
	 ctiarwAOH7ETuxJcTXPl/+wQymzw8ZxmrJjl8tSTJ7xED3e3WFEFZ8VoKYqHMqJ+gFJv1
	 TFORqMJ4HXPTjznIyNdBY/ox/tU9szry90Cfplxg/eX4c+Ri4KEsXXaU/nQ5UiKUInJXa
	 HV6tNMoaficKUNQsv4g8izK3fwcr1az8QFakcPSj8WzGTMZtg0h5TTVxjTlN/YlQuSHuv
	 LOvLZ3fWu8Sn51Tbmxh2tnMQWjl71L1QzS4SVX4wAtN/pkSz19rBNOQZk90Pl9dQ0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
	b=BP3dbZ9GZImihvdhIAz4ItOTlC2Pi56PV7DMKPmo6feSBQXeirD3jtw3fLhV0KUmcyR7
	 T7WkolNCik/+M3Ealha4b/QPeDF8YAG4Ke9AjmvP4K2RmWFq+9HEpIwGnBAS26pW69Xnu
	 i87qjjdAn1+gHgi3kLFqgATrOGW94E1PRONxJtUmOsqiBw9DwSEwMLnaRXsna0mc+lCo5
	 Onj+X/QNfTaaxmNhh2AGZBBPq5bzM00tjAWsl2U1yy6yJ9zY0Qq/YY12gy0RRVgTynTRe
	 WP3sgwmSQfBycLTqFYd2aOLKm/mNlmMoqpqVcKmwLgNxh7exRNb6/dxCgY8GVIPUJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uki9Xqev;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D00606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uki9Xqev
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SJoM804635
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=esyPvAPATQb+Nq6mRfr+4H
	t+x7VZ6VcTupp+2lH0JtI=; b=LtEb8cO8mCBLgD8g7VEjAAvMytB/PXUMurWEt6
	gnoFBplhArQoLvTcWcn6rixsHbfxLtHu3hX7DBRKyvFH8sH1WqOaeIqyCdliGCH0
	CKpUCcECtWfpiOqGWkoS4s8XuuowAFo+WjmuhbsfRvIjWbpA14RSW4VWRWbt3sXK
	nVYXPoK0nRXUdJaoTj+SnPXau2/45ltO0Nsv/NU0pa8dI9dDIgPrK9ThJaEyvr5Y
	wTKmCtMfSa5cgsNL9v0OKMdCydDxEwIL2hbyuejvZIsaosG57ekIVDBy4TLbUIu2
	xM7TwioLWZPOtIkoF73Yo1h903opKjnpUuD4erKC3NQDOs2w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbqcw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38acecf9349so978611eec.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 21:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091756; x=1798696556; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=Uki9XqevzXr3cu7DD9bA3T0Axdmtu+r0N+DXoQz47p/qnsyQBF3fJsRaeREVMmpES4
         bpGQy5anrYH+otiGgaxKTWmdSGU3FAJ0cqm+OSmfH1y4pc0hEZPvPaMWf8czQ0Z58SfO
         7PkSd93Qre29l5S2fILLezSGQeJhmEk3RrCr2tj9qp1kKKDmG1ZI7lWlnwS4Yeb4vGfE
         u4zBC28hfSuyGpK6ee0QZ15oPphff9u9XU56Bk5XRMWxsFflYMpUGRm9IBr6Xihrn8pz
         oNkl4NXdP+WhjKbFf9xUZtE9Pjjv+WbWbOUTQ9Oy+auFW4cmxaD9+WMqI+f0kcoKqGfJ
         fyCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091756; x=1798696556;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=cOF2qUqzSrd0zpf022ZO6sppGgrAVGdFln5AL31O5FkXax7bSxKwgpp8QjfkAgHfCK
         gT0Ntc3L8sTZapqV7XRty9oYf5Y0DQWOxMYFlHSk3lnJJY+PBpS8EKWwOewZtS5BrvBZ
         6+ZDY2KvtNZR2d+6dg6Y5LWJwNTURW+JXhDiBecWXLbVjbw9ysmzyTYynoOtlV6B39FN
         zyJkvGVZKsCaP7VmgpegqViD8rhLOs4O8r2fbZnRcQ5v2O5y7eLGadPII1oN080parny
         1AfmiKgg7Yn5SD+GrK+KvdONLACvMMdOWcNbp5P2i/gs/VPDSJyXhomI8yosiOMqOfE4
         gBaA==
X-Forwarded-Encrypted: i=1; AL+hErFNlJhvBUsQdJtxgWgMhTjdadv75ahnQ0Aw9d5l3TlBlwSx1e/Fr7sSntj7HVcFojsuCVSD1YChe3W1@vger.kernel.org
X-Gm-Message-State: AB4q+uFbiaUS4FHhcsbt95sg46B0ojhuoSx/pRLvfgGk+spsQfp6PJrh
	jr4oHKbAvNZMyjuv4dQVg8rj1HYkBUk+jqWDSA8wsCbYhFNnbj4htzZmKtBJyENKT6e7CEa6ZIx
	AeTq8dBL8/8JSRZzG6I0yRy+Qpf2Owz+ZCbZUwjLy8l7mhw6+tMagWWIalvb5aEwC
X-Gm-Gg: AZFdTZe9tpJV/APQ8+xp9sU8vfaBvxyBdBmCfogKoIj/EiqRqUAfRqBdI4v1qd2bmk7
	Ka0mSPUGIXAg6rqOXK+hY4A7PacNjNQsSvgA5hCeK1wX2MmdPOltCiK0iUUwPB2CUC2KPw8WN8n
	fmQ4yh4JubK/kAoVNR8c6VfsDrxrknVTGaTWQ1j0D9Dcmrnjp67UZ3bLyFdbwisEJVsg1H75B6a
	/y8jwQn0rZ5unGWoH6k69G+hwDJ2aM1t/tJrZ321033DNyVPANajP3Bq2HoGC4Ty0uHdl+QBZRh
	0g24vKnVrBHxesN6cn2pQXLzEMHQD1uJIe8kTm3Kbjcl8ZBsxHHwieS6NdO97r548CRRvXZ8H/Q
	VXGr40gQJBXYwfMB1aX4QovShnHF/HIbY5JxQQ+rgfMhyG0oUTo3Xn9TH0SGshcCeDG5R+dqZuI
	2QI3eA6UDcXcPlyVg=
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10621011eec.15.1798091756438;
        Wed, 23 Dec 2026 21:55:56 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10620965eec.15.1798091755914;
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 13:55:48 +0800
Message-Id: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOSzLGsC/yXMMQ6DMAxA0asgz1jCFkFqr1IxhGBad4A0DggJc
 XfSdnzD/weYJBWDe3VAkk1Nl7mA6grCy89PQR2LgRvuiLnFT/CduzkcMtoa45IyMk0+ELVubDy
 UMCaZdP9NH/3ftg5vCfl7gvO8AMF2yeZ2AAAA
X-Change-ID: 20261224-qca6595-bt-support-21fac1145d0a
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=1223;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=PwnekVCH15tiUi2WruesSlC0RVOkiGSoCHB2ybBATUI=;
 b=LLqIi08OpkOG4y/mauNdoD5slYEOIgG28Nfv9Mu0wDe3pFpOGCY4zi5mzI3ftXG7+JYklBH60
 hucWGj25O24CbAtxWC7e3hhqmG3dMm2NY/mTepAA8SUWdXVCpP9bgjn
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX1plg4b2ADoVf
 M5+fIGl9wWxn8E/q4Xkz7xIh4cQjTcZM8Dp6B8+KWlrWJUu4sma9PM4FFUH7QR34/ev+7wIq+Ct
 vWJPyWbhgMlgXxElOMNjW7vcKuBImmo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXyNTzsoWUP8bN
 oV2JUaZzJ4/WVJFJi7uFewg+ORQThr7Be8+bGI5bwWrrvhYusslqiu6OGXeN93qYMFfbB3CIBe7
 qfIp8uHmVKMjKDXVSClejUo8RDDhZtPGu4idE0ujMUrpe4qD9moE0ofdXdokSl0JJMswGxBto63
 GrM5sqFxaG+TH/OFkquMIf/LONq60d4VFqFRcTDFseq2itcDpRFpIaVhU/NqiRuAaQEuNqNYpmh
 6+JXma8HoK2rF6t8o2YjqUJcbZGLUttEKzEMS19ANkbyOUi2JL9gKqK0mkiHZHxqMMaox0+U857
 raivvuFRz5/FAifSuW5X9ZqcXb7RCwMYgQp/lZUr+KU7uTgMEXZAhunhOtkDQkckSruzM2MEHTr
 99JuifRI08Etycr1k7NY/1PTCE12jRNm6Uz+qmibieCy2qPLWAPnBtFPZqPj+DBPu1/18b5nGYC
 nx9nyjWyMnET0iJTSAw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb3ed cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qDYLbBkia_Ydw4uMt0QA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: _Ml9G1aonVMwh_S7QbhXyARCbXMUoFQs
X-Proofpoint-GUID: _Ml9G1aonVMwh_S7QbhXyARCbXMUoFQs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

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
Junlin Zhang (2):
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 ++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 21 ++++++++++-
 4 files changed, 78 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

