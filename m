Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528074;
	b=IPCTUVV/zbSkZjETI0LEb6PEP8OVpPGRVVltGI8ffO035m6qGpZotnOZ/XCcbzXvc7Hw
	 i++Gcsml6F6FW9RZ5/geS2mhTatFYq0PJKxEVsUwBWq3/TPqwiiMmcchm9TJAbg3Nndf7
	 0vwhAWhArTLu/8ZDiXFPbOvPDbaTYZ22+qz5JEtojyCW5K0fNkAWcEf/cZBk6wEM3rfNo
	 SohaMTt9rsesB2RmoHTE7SO1XGazTcgOR8v0FPsCoquIBSEhTU2KufNs7suPV9/q0SDLc
	 soOn2Hup2REP2vHwKX1mq7U7zPSPuUh51mLvPdxBk7Seh6izCV3EoTv5GSKMBRGq6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
	b=lETUwMFSKxy0MradG6lM+sCd1VafTIoulnSnVDPvSXGfjUaop4Mg//bedKjWKPlg4+fJ
	 T4XN2HZphj/hrcZVzm1mpo+NtXmiExgUxbtOVZjHvpJv6+bF3RoOSy+B3uo9KhngxHZMR
	 aoaWDzijD5fySYw5xyyPs+AE0TZx+GHhyyqlU//VFfEB+rzkELhOkOz1RI1gQx6D3uA85
	 WjNtd7f5WGnySpdqcW7ny6WwlgQnomgBtkSHjYxVtl4U9nfmniAiRs8wwc67tQiMVNm2U
	 KVh/UNZus8FasBHiEWXQG+zxEK3hmvFx6v1911pYHA4uyh54jxWIG5h3H76tA6s1wrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76246606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76246606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mpGw2149715
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bb5H9czMF06T+JoMi+nkub
	NefFkfI2B6oQb+3v/sERw=; b=PYcJgVAZEwdnbq7QMavVo7+INudHazSzb8Brhq
	DgEE9vprKdKLtd1o3qzksll8Zvu07F04wr9MdgJtg0jzMaLfr9WOqQpcd+AxbI3i
	0dSpjTdJNMVQCkm9pLOPDkYJhjdIhEjpINMydczNuPqasrVwWHpYN9MQrNL0i0zb
	IlZGOaT8lBE6kKIqeD+C+kXZ8u7ryaSw7+GoOpmu+thcl3NNH/yBGbbqPwoPzMxC
	HVbWZG+k9eNFOMhyPzRIal36Dy90wNyIH7qbN3WnufONcI9nlTp5eXsJWUn3skVY
	X4SB4CsdnbFxkwRyG6QrcTq+utfYI2KPnSfsS8fQng0nVU2Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7hyqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8241684a91.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528071; x=1799132871; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=g5EyiXoMN18sDg2lYfLcu25r8hG79AQWXpZziNT08PyUT3S9pf6RaHML2q0wAFoh+z
         YIVPJpTEQ2wn2vS/6fGQaF43ualXZgG1Jpmvr9zF0wqRU9OFYNOZZjJwgnDJohd3BD64
         +3qYECvHVZwWRDm28QpSDlENxKiQZD+JS2suC1Q8dflUy3l1iWzw6pxhru96FcYEPl+b
         qxl0dZmhqT8iVfnSGy4rn/4AlDyiQ1C6Du7UqaQJGCT7sOwcZgnurPqwHZ2WhnU06PgO
         WyozTOPte5OrC4ABsuUa0EMvruNCM92A6lnk4O/tWE9bLSidFRc0JV7bhqMGBsZstb/Z
         aFCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528071; x=1799132871;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=14W6fLPGVrMdRi8N3wiwc2ZA0sQu/FJzhnpmNSdXYdZwuflHrZAAzTnJkfiZ9FWldx
         WyiY8T4U5Co1xvS0PC/dxm9WfI4/UUuOQ9vXZhiguFr+Pof+dXRee2XSTa4rIZ1QufJQ
         qGpWfVUELgRtj1/F9gF65i0Vy1MYmiZ6XzhBESNLbj3eyA14s2g2P+u/0HHmIiViO463
         kejSJlUiM6D7BVo1UwnhQlZzfziB9FDOix4+A/5Jqv/EfuKNSa/W7DABPW8LTmCDwOmU
         ei2zzk9DuyWR0CflohhDk6LiWjbjoxw0KdZ/85ph30Bx4LmZcWYE+P3FFcS7mwYDUv9S
         r6Mg==
X-Forwarded-Encrypted: i=1; AL+hErF89nFtjcK55VSkfwbTPChGvd6cfe4QtQ6QFz5GHiTMyrTZd1w7eziRHAVSyUxghE5OrPboIqxZqXFO@vger.kernel.org
X-Gm-Message-State: AB4q+uEojUJrVT9pVxzXYYk2QFa+Te/n5C+UaIr/dvB1AiR3D3ic5Qh/
	zl+FK/K4gbHocupnLz3ocL9LwMUpLJxlLLw16gys8ajJ2MaJDaoV8DDQNzUZ5m/cbfKy/Nye1bc
	c6S4fP7YKSZ/qWPcRtbBHsQZPmXaCIVDW3ggzNh4cKFHKKRgasqGOwRtHFqLC8Psk
X-Gm-Gg: AZFdTZcjzlmP5tYgcq3+AC0IH+PMrbCevpB2J1VpXCddG2FWnWhfBNJOX/OZQKKEH2p
	raxzz1n+RCivEj15raWO4U/0LKB23rlk/eKy/TE03EsvrYn5K7uziGiJtfA5uH1WnR3/zYCgp3p
	n+DjPkzIM2MiXdFXWuRdqb13qTymmCb646ezcQszGUZAFz6i5MKr4wFopAqPTUN2VEyRJQOvmU+
	/MWJNjDojFqlZevwRRTYcH2dKP1usQQsW1Aeb31N6QygLUcN7TeuP1yrP7FjPYfaEFRG9gCYbbq
	9FcXGc8fm1Kxr0A8QsDkMP5PBRsySbdjPz/uMb6f2rkGv+rvQ5y3L2FdChFA2766xOBaDTTs8xs
	Rw4QmY9JDpaJm8wH1LGJq7wFvgNuWsqijc1KJleaTEfnoinXpQ6KmoUmPso2QAfeMDDrajrSo5J
	fPxRItV6ZNd8c5WEa5
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107855a91.41.1798528071275;
        Mon, 28 Dec 2026 23:07:51 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107839a91.41.1798528070840;
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
Date: Tue, 29 Dec 2026 12:37:18 +0530
Message-Id: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACZcM2sC/32NQQqDMBREryJ/3UhiVWpXhUIP0G0RifFHU9TUf
 JUW8e6Ndt/NwAxvZhYgdAYJzsECDmdDxvbeRIcAVCP7GpmpvIeIR6nwwgZlu4JQTQ6L1taF04o
 deSyxypIyLWPwzZdDbd776gPutyvkv5Cm8olq3PY2rDE0WvfZv2exw39vZsE4y1Dq7KRFnPLkY
 onCYZKth7vQC+Trun4BpV2qqdQAAAA=
X-Change-ID: 20261202-qcom_secure_log_rfc-304aed95b6b4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX3ff30ytPzKtW
 CMGGX4z65tWviniYjY291PoGQLA1UQyHWePBxl+S9T2oH0NBsaBNfQ/ftfkh+UTbXtqF852jarL
 v93exJLEWQxMkfUOIRC9rxc8Jw6/5oE=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b335c48 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=nOa358QJ0SWhr_NhiUwA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: T9FwHIZTM9VVjARCnrX9fD6cTxONBW9y
X-Proofpoint-GUID: T9FwHIZTM9VVjARCnrX9fD6cTxONBW9y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX464PHTJah8N/
 ekITZZpwRUusIqFt/tJdrZuO4/m4ggA8CaZUj9QnKoNAOLS/HAYvIzaJWsNK8SQxVOzdJ2GlLNv
 NHX4ayX1vTEQvveRm+E2FnaXs8VZCr7uGYwWAaHGWzatzfUBfexeAf8rH49OximLmwIce0PjTEf
 q/O9P/PSkrJRM3w59K45LZLgA4Hy17iHUE0b+pcLaOZP2KzgUgrqEwuaDMlYu/RXlqxPxPzLnle
 f/M0WB0ni0ok8unYKva6OSF2P9+bPiU4wgMmgqG2YCfQODaHialKPMmGdDwW/bzA/jhkp3pHwY7
 I6KIwjTqh320NCkrB4kfNISj1gmHMwgIMtwZ4+dfDtq+X4Rp0XfMy9x+jDzN7fy5gwz9v+P8Odx
 4oBXSi3QMSE5ISAeMx2l4gk2jpQRFhBo82eYIWEw8Jp0GgQ8K6kaS00gR3N2rl148+q2P2XjZhJ
 coAu+nDy3S5qFHWlZ5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Hi,

Qualcomm secure firmware maintains diagnostic logs for TrustZone and
QSEE applications, which are useful for investigating secure firmware
and application failures.

This RFC adds support for collecting plaintext TZ and QSEE logs
through the Linux tracing infrastructure.

The two log sources use different mechanisms:

- TZ diagnostic logs reside in a firmware-owned buffer whose physical
  address is published through IMEM. The buffer size is described in
  Device Tree.

- Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
  with secure firmware through SCM. The buffer is retained while
  firmware may access it.

The driver checks whether plaintext logging is permitted and
periodically collects available log data while tracing is enabled.  It
tracks independent consumer positions, handles ring-buffer wraparound
and overwrites, and preserves partial lines across collection intervals.

Complete log lines are emitted through the common trace event
qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.

Future work:
------------

- QCOMTEE CSecureLog: Explore support for the separate CSecureLog
  IDL interface using QCOMTEE memory objects and SMCInvoke rather
  than the legacy SCM registration mechanism.

- Firmware notifications: Explore event-driven log collection to
  avoid periodic polling when firmware provides suitable notification
  support.

- FF-A support: Investigate FF-A-based memory sharing and
  notifications on platforms where the required firmware
  capabilities are available.

These are not implemented in this RFC and would be considered
separately based on firmware capabilities.

Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v2:
- Replace userspace buffer access with tracefs-based log collection.
- Move ring-buffer management and overwrite handling into the kernel.
- Add a common trace event for TZ and QSEE logs.
- Add SCM interfaces for secure log queries and QSEE registration.
- Add TZ diagnostic buffer descriptions for Kaanapali, Glymur and
  SM8750.
- Link to v1: https://patch.msgid.link/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com

To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Kuldeep Singh (6):
      dt-bindings: firmware: qcom: Document TrustZone diagnostic log
      arm64: dts: qcom: kaanapali: Add TrustZone diagnostic log
      arm64: dts: qcom: glymur: Add TrustZone diagnostic log
      arm64: dts: qcom: sm8750: Add TrustZone diagnostic log
      firmware: qcom_scm: Add secure logging SCM interfaces
      firmware: qcom: Add TrustZone and QSEE log tracing

 .../devicetree/bindings/firmware/qcom,tz-log.yaml  |  62 +++
 .../devicetree/bindings/sram/qcom,imem.yaml        |   3 +
 Documentation/devicetree/bindings/sram/sram.yaml   |   3 +
 MAINTAINERS                                        |   8 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   8 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   8 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  15 +
 drivers/firmware/qcom/Kconfig                      |  12 +
 drivers/firmware/qcom/Makefile                     |   2 +
 drivers/firmware/qcom/qcom_scm.c                   | 109 ++++
 drivers/firmware/qcom/qcom_scm.h                   |   6 +
 drivers/firmware/qcom/qcom_secure_log.c            | 559 +++++++++++++++++++++
 drivers/firmware/qcom/qcom_secure_log.h            |  33 ++
 include/linux/firmware/qcom/qcom_scm.h             |   6 +
 14 files changed, 832 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-qcom_secure_log_rfc-304aed95b6b4

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

