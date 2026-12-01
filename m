Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108525;
	b=MVt0eiAtC34LcWfXTElFRJrwWwDyNeYyphwa538h0taoY86YZVZz7xhLsavm8AZbZGT0
	 Zwpbhu/bupbhjRsgrqKftgZsmsmdm8hhvDI5uvrjVjkqKkaHv9ArzjIGWFKWhELJaHUXm
	 s33RusVFFXD+K2oTbDtPeX4IsMWZ+FWjaZgiU6/6EOIlVusVJjkhHo3taMbFXnKTqVgVl
	 PApHCfu9ZeuuK+40RmqPt2MB4dmK8SUjYI7oDgzBfu4SrcSMz0ql2cm1Mg34myKz2hrEW
	 Xfj8E58NeRRpQ74rnd7OOO1w75NEzjgic5fZmMPva4A01HpHA/t9+/SKuQuT2V6zdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
	b=BzvMWA9llgRuZRfAbR++XYCMKevuYvIxsOmFpdqtXOa0H2obgchlxst5cSJNFqoKFC5O
	 7VMeBqcdZ4OJuwijRYRc7NkztIEF0KHc4Z16+DozNFUpn7O4qry7Hzm9RuNHy0abVyqwe
	 IVNlEURdBBeOkCSqkFudfuQg6OAYooVK38x1l6zJEswZ4bin6t3ci7SOhtyZ4zku+iMsv
	 SFcP6l74czw0Fv83ElJeE2FeX3yfQw+PTITQYpY1waHAoXxtYU8Zw3TuINmBDol7sLUMz
	 Ma23kaIGWcn/9nbdIZJFHPQsW+h9BO1GFFAybjZl71WVkWgb96z7PAx79uHZScJExnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EA0DbFoH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EC1606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EC1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EA0DbFoH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14tvkG742461
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHU
	hxOBKemM=; b=QhnaMStzxw/hJ/brBOf3cuMFFfjK8X9/5vIwIQlVnr08hvMCRmv
	C9AqIL/aRxqJJ71IUzNRWM1iF/ewDfxbS9q43UqPGudy+g/QfKotSd59IM6nKh8s
	9CvKXTfmW/fAKBzvQIeNAPT4yipWBuplHg8/+44/GDFnr9uURn93GbiHWYp+tZWg
	eLqvpUFjxLz63upTgmG+p+HWNYSQrdI6ULG0GxX91ivL6Y8mp5qO1Dkq9ZCKAz6c
	RWVPw7svTCV2jhhpcCRN2ms07QJBkjw7DMHGpShzCaM2vmfi+qD1MzkTATH1TZ4h
	GyRAaGyXAjARNavjmqcq+WcL3O8nfqDLv7w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rf06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:02:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso147061355ad.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108522; x=1796713322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=EA0DbFoHWX8mgs7zgMtzT8v3Y+CjWryeKack7g/H+4OdoRvl3zVZjrojyzn5S61jTf
         +FZFnSqpin5kn0pdKUMVzOk44N6aEXW/x2zuEZd/EL6qjNEuJFhP2ceKQknFc410lvkR
         wszvuYYTUCVqTP3Ygv3TTGUyg4+J1CIjAJA/5CwbBWNhJQFn25MiVfrGyPqcQNkTYmNg
         WUMoPls3xB/VdzsVseXKm4Apai4Aztpe3Y2bHlOTrgfHJ2SH6PVXni3nxHe6ozgEIEnG
         +7mqQzjCYDPBQcL+ppYbfYiNJILevhTlL1cmCk9LHRtJxI805+2mJbPfaaztL3xLxZTk
         BtRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108522; x=1796713322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=I3qI1rwCDQ90Coo321kJi3c7P1oGKmSBuH9s6HNoqgdUfH6yOx8ltD07rBIRZKkczE
         WJdyohWZ4K5CUz/U0M2yTNjkhHzKs+z/o5jK79IHM7HIuAvzJkBVgYixmmisqOPFi6UP
         gwzty+7Y8XQFHm2wDMsx1xN+rm3Pd2VbX91KZMz/ejNeNmyDBX22S3RrgEeGw4GxGWP1
         Em7TPfY0owRAlZqe7d6KPBujAVPv1/ZCBXdWGge7yu+/CLndjeASPWXuGwR5PNiroRJP
         R3zfDKzKDMLz+GexEinAdD+6eMnn6DFCiHpqKNKUYl/Qd7WRdn1JFCNI3vNQAfm/uNyr
         79FA==
X-Forwarded-Encrypted: i=1; AL+hErGQGZxInMUOlcP1AfEJYUcnZ8yVaua2KR7OdRwwXu2AembS5E8xaE8P44DfwPrjC3lFVlxS8I7dRI9D@vger.kernel.org
X-Gm-Message-State: APuU4Z9JGB25TJ7f826dwqc4mMe3cZ+CjoUg6+JrdcoE2MJ51mjCaUZz
	5gGJASnkoAjyzYL1ExcdwYPDgnw+lcNSUBoROwYN0MkUzgSAhbBC7Nj0Ec3Fo58FiUILvMd1PrK
	umhOGk2z696yyQL6T5pHf5kqVUUC0e2WHYiuEr+6D9JdqvLBY0VbkMGMERJqWX0kU
X-Gm-Gg: AZFdTZf5TSSrm+qlF0vZzThE9gI3rCBoZ5cy222msE0o4ZGB5YoVla9UULcRVodHger
	tqVSL8FFul4QTw8Ov6i3dCdLIK5fGm4+fzivTEidD5vQZ9YUEnL61tmIbWWl0+FWg1rjl+vad/z
	fK6YHGDwZxZWCt7kLzsGlcbfSk3/C2N+mTXK6VgC5OJuTvgKAmw6ipoKujSKl5B7RADo6svlvrW
	BkPlitVY/S5A/uHDSE4TpfOaoxaewSzdImLFgJ5714xXNOfrZidTrlwzTW1+nBA4VPuopQMUNiW
	sfWZjGTlR+XVjLUMNDXY+/c5r4X26nUyZ4YLPifoca0qepWJda1Xn8X8HH6SpAo9d23oOAqyAZg
	r479jjp+unuEmG2Co6gBlSSpOK/4RlAUVnz1bZIg8VFIuPBsT9lcQIIWpq3MHnd58khHw+i5XA9
	rThsiPUbG7BNwIOYqhYpmDQBg7yIrKDGKP
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343512045ad.55.1796108522317;
        Mon, 30 Nov 2026 23:02:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343511775ad.55.1796108521782;
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
Date: Tue,  1 Dec 2026 15:01:29 +0800
Message-ID: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX6BpYrn6CtDcn
 e9VyHMAR8TZf9mtX28Mxh4a9NEg/l6yQntQYHJMaKghgPGFK7eBZZ9TgX3uDJl2X813rWyiCCKk
 rKfUTn6G7lbWp8giBriOJYE4brCRJvF629DCGUlTyIm/N2l0KDZIUEJOxuGNNqgOZ1hxz6c5Qqv
 JJRfIFCuge4TY+i6e9YmQwUIteQT2PxfZedn9dpXvOVies0Gg2OjF8eK8N5l8I03nVdSbAHlhhg
 aVPxN7vnJhVG4LK71CC6ZR3y/GsWrDHsUWM24rmSFRnrwiOEjzy0nG/xakAwMOezGvrniQs0nl0
 PJxuGrWR1shrhX9/pzAEjqGZbhE8XAI3LpjOKoxTkFEMBzKhbi5YrJK2YLVT1VqBecwtUUxi7em
 syEPC0hjPCiVTVGOnDB/5F2YiKcJgK7fA8kdHsJeZr0KLE/k0xPTQgsEEz0n8rEiC61O0A/FQ1E
 XjhnIKwaBBGpDvlT6rQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e70eb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nb_m-I5v7s2Ff188lIwA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXyHqxO7Q9+wzA
 Ht+YT/TDWS6KXNth5Tc7YfIxVZ99WdWV6Njx+Vn8LJHd6M1WobxaUj/isQxZ56kjd79pIRGGHKD
 ZFOzaXWQ9GJhACqWBFKJ+w0LqApSUK0=
X-Proofpoint-GUID: UlrakvrInwwI-YkRyVokaxx1moy09CQ5
X-Proofpoint-ORIG-GUID: UlrakvrInwwI-YkRyVokaxx1moy09CQ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

The HPASS audio subsystem on the Qualcomm Nord SoC has three QDSP6
instances, ADSP0/1/2. They are not independent: ADSP0 owns the resources
the other two need (PLLs, AG_NOC, RSCp, CESTA, THROTTLE, QTMR) and
initializes them as part of its own boot, so ADSP1/ADSP2 can only cold
boot once ADSP0 is up. Their firmware also cannot tolerate one instance
going down on its own -- stopping or restarting a single member leaves
sysmon/glink_ssr notify requests to the siblings timing out, and the
whole cluster unable to recover without manually stopping all three and
restarting them in dependency order.

None of those shared resources are visible to the OS. There is no clock,
reset or interconnect provider for HPASS_CRM_COMMON or the AG_NOC bridge,
and the AP has no register access to either; TZ programs them on the
owning DSP's behalf while authenticating and booting its PAS image. So
there is nothing for the three instances to reference in common, and
nothing for the clk/reset/ICC frameworks to refcount. What is left is a
firmware sequencing contract, and both cluster membership and which
instance owns the shared resources are inherent to each DSP instance
rather than to the board. They are therefore expressed by the compatible
alone: the qcom_pas_data of every member references a static per-cluster
descriptor, and ADSP0's marks it as the root. Instances whose descriptor
names no cluster -- which is every PAS instance on every other SoC --
keep qcom_pas.cluster NULL and are completely unaffected.

Two invariants fall out of the hardware, and are implemented
independently of each other:

 - Root-first bring-up. A dependent member's start blocks until the root
   has booted.

 - Coupled, two-phase teardown. Stopping or crashing any member takes
   the whole cluster down. Hardware testing showed that whichever
   member's PAS/TZ power-off happens chronologically last always fails
   its own graceful shutdown ack -- both the sysmon SSCTL QMI ack and
   the SMEM-bit/IRQ ack -- regardless of whether that member is the
   root. So phase 1 fans the stop out to every participant concurrently
   and waits at a barrier for all of them to finish requesting and
   awaiting their own ack while the cluster is still fully powered; only
   past the barrier does phase 2 let each member actually power its
   hardware off. That way no member is ever asking firmware to ack a
   shutdown after a sibling's hardware is already gone. On a crash the
   cluster is then auto-restarted root-first; an explicit stop leaves
   the ordered restart to higher-level policy.

The remaining wrinkle is that a cluster member must not send SSR notify
to its siblings, whose firmware cannot handle it, while still notifying
non-cluster peers such as mpss and cdsp. Both notify paths therefore
suppress receiver-side on a cluster id: sysmon (in remoteproc) and
glink_ssr (in rpmsg). Since RPMSG_QCOM_GLINK does not and should not
depend on REMOTEPROC, the id is a plain opaque "void *" cookie on struct
rproc, plumbed down into the glink edge rather than looked up through
struct rproc from the rpmsg side. Note for rpmsg: this adds a cluster
argument to the exported qcom_glink_smem_register(), whose only caller
is qcom_common.c, updated in the same patch.

Changes in v2:
- Rebase onto next-20261127.
- Drop the qcom,cluster-root DT property (Krzysztof); cluster membership
  and root now come from match data.
- Use guard()/scoped_guard() for locking (Konrad).
- Drop the of_device_is_available() check with the property; an unbound
  root yields -ENODEV from qcom_pas_cluster_wait_for_root().
- sysmon: also skip siblings in the sysmon_start() catch-up loop.
- glink: return NULL from qcom_glink_ept_cluster() for non-GLINK
  endpoints.
- pas: signal root_booted only from the root's own start/attach, fail on
  a crashed root, and raise the root wait from 1 s to 10 s.
- pas: enroll a concurrently crashed sibling in the coordinated stop,
  and leave its stop and restart to its own recovery.
- pas: pick cascade members under the cluster lock.
- pas: withdraw a participant that rproc_shutdown() doesn't stop, and
  leave the cluster before cancelling stop work on remove.
- Link to v1: https://lore.kernel.org/r/20260815132541.1575121-1-shengchao.guo@oss.qualcomm.com

Shawn Guo (8):
  dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
  remoteproc: Add cluster field to struct rproc
  remoteproc: qcom: sysmon: Suppress notify between cluster siblings
  rpmsg: qcom_glink_ssr: Suppress cleanup notify between cluster
    siblings
  remoteproc: qcom: pas: Track HPASS ADSP cluster membership
  remoteproc: qcom: pas: Sequence HPASS ADSP cluster boot root-first
  remoteproc: qcom: pas: Enforce coupled stop/crash for HPASS ADSP
    clusters
  remoteproc: qcom: pas: Add Nord ADSP1/2 support

 .../bindings/remoteproc/qcom,nord-pas.yaml    |   4 +
 drivers/remoteproc/qcom_common.c              |   7 +-
 drivers/remoteproc/qcom_common.h              |   2 +-
 drivers/remoteproc/qcom_q6v5_pas.c            | 648 ++++++++++++++++++
 drivers/remoteproc/qcom_sysmon.c              |  23 +-
 drivers/rpmsg/qcom_glink_native.c             |  26 +-
 drivers/rpmsg/qcom_glink_native.h             |   5 +-
 drivers/rpmsg/qcom_glink_rpm.c                |   2 +-
 drivers/rpmsg/qcom_glink_smem.c               |   5 +-
 drivers/rpmsg/qcom_glink_ssr.c                |  36 +-
 include/linux/remoteproc.h                    |   3 +
 include/linux/rpmsg/qcom_glink.h              |  10 +-
 12 files changed, 749 insertions(+), 22 deletions(-)

-- 
2.43.0

