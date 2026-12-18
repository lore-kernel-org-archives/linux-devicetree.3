Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573468;
	b=n5pkqV2EVpVZ3tbUtlJ8tpNWpqHqXuTw0Jluw89v6NRrW4gNejW6RUQAgy01ai87DLfU
	 T85sgwEo7WnKUmqI+vckIFI7qSddLvOnpXa9PxB7vgLXf6ARU4pbaCSOwCuQ1yX+GhBMa
	 w3Ah28dD96lDIv/ypknvE/keWufEPLZ/oJwvme299K5AGlVnYmTEXeyIuNbM3qWjQhrdP
	 9pgTinIBEzGarx7EZ5SBbqlKyLNLxo94DV3q76j9KXS+gQTRfiwi3xgkdElVkIRl/gs3S
	 TYg4Bf4JdP03Uc9H/Rm56Ac/87J2xyjOXkxseYXMys/vxENINu9sEii4zSfB5JzAH2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
	b=Y5WNy1s3YU/tkAVUhldEcU5eqkfj/xiTnL904LcibZHBr0q2qJoZysfAYZBhRpFardK4
	 9tNkbeTAApMsWiy5wkKGu1Szek+gZ2Xp/v3eH73U/DwGN2+YTbKImbu4fBYT6bj0LWZf5
	 +8otpIVHd0VF9ZArgOw/p/9WhjLq3w8qVoR0mva+JA+qkvxPzzTdoe0mdmiZsGynx+grd
	 4TCuztTEtFYNXvB9TV9WXPZuMjooRpMbYHSS5gHo6hpZFAuSseB0xmLLitBGR1LWsfHT3
	 gd7ttTcLQ4s5iZl95JY/HFeJJlMS6zGfqcZIIURx/ubdRoCQ9bPxO8slzgLnlaFjSnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KORpCnBI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixq31xFs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03DD606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KORpCnBI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixq31xFs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ccS22107338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:57:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=; b=KORpCnBISaJ74ocx
	IxZVV8fht+HEszhkAPAz6PQeRogdVIwxW15RYrebWWCi8lLOwg2ngSfapSWbOEMh
	RQzkA9itkJyl0k6hffeBdn9x14BKWqF8w/xRWUQZEOw+9T2CM+Sy/eePvfR7ba/v
	guoIwGHoYJ6QFTn50EHfpvd14puz3XiSFaW3L9MDeF4tQhhCYV1JxWNHanwwHbqM
	CzRQPVqkZl+LGxz30zVFXnBav70FDu1WEq8QrLzqRGdBmqfOOyhDzAKWaR1kDqpB
	+ZW+FRoXRAFVgiF5Ln3J/agnDmx2qgAyDATXUuwziw/kAFulJdNovmWphwr0VXjM
	3JH2sg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8822ry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:57:46 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7c02b89e5so21203607b3.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 21:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797573466; cv=none;
        d=google.com; s=arc-20260327;
        b=WOWe0iquTS3huLR3sRPhB2vNlkYuiMS1PC662Lk0oEuftlX1pNNkvVqs1+XkCC3m1+
         HdbgQxtps6oy5vyV401TppmOcfLnSgUUJoubk11saAHWQsnCuFRLahnGO/1DjupECV8z
         XoGDhi00hkHWPYMJ2HVn/CQm7a2Tu8Puch5vR2tSYgYaFHBuBf0Np2sH6V46mOrH6YTG
         ErN6a3MCDkc+2xoHIGJTci3lZNPFZ6NB/q3eMjzzcf3sUxM92bSneV7LD1dfknENDsuP
         77mGZtVc0FDtBPyxAzrDF3E8aKDr+cN3NQm/nUfBjcOHnOOeV+EaaUDaC6ED+c1YghQI
         ElxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=A38i9v9buM9+4GfvpOFt+crFVejsMLYQOOz1CdSBT3J2YtVq9hHBuMK4Oj84iBsAdg
         Yq0g6Nm1MJTOc4hpJmiz0n6fnBOlWV0nXxpV8nHopWY9sqAQxfD05JWV/RCTZ26K86rv
         XeEg74zERoAUsGu3IzES317mjIVOQjNqD38mgXF57pN9ESjneXZmrtI00twAgk4va8bb
         cN7HYfTXT4y0myXBA9X7rseMJPVuLnmmdXPObx5l7voA3U3wKUbnjrov2UI+CygBsTN0
         gPgmzXHSrV1GO7WHtInLG2+SZd1ZuZf5TzH62ZB68R+Nuiv7cRhfUpiguqJeH31BgIjr
         ZnvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573466; x=1798178266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        b=Ixq31xFsxB0eeHdTVXISqWp6zgzz9M8ngM8qohwL3W6TTDo/E1HERs+JUcMcI4LE+m
         036MPqkpcPmFtghLv7yf7hH/B/CRC5hOF7vuvzmLCu4zL74U69gaLt/QnDqN+dBRTItn
         w3e2xRLce+wllCqV6XVoXtxX8IqJyaKhpXX8QlDOMMFWld5u8KP9SSqRqTjndhzwfgI7
         Z0U26NDbYiO3OYS8iRmyJzj13LbgAOWUdmel2oEvHKERKmG/2l3dtjhZ0zAvztSmViS+
         RwwG2n9w2XOT+01ai9vOhltD9psOJI1D+KpYTvN57YRdShch1WQpo39W7TST8k+5XQxA
         v2xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573466; x=1798178266;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        b=KwKJVfylzVzYl7H3+R3GLZXKA/qmZ75zTNI5hSEYCb+hdZJMRS/CHwcrMIWgSzRrfY
         nYdzpiev5YIgZSxdbSdIKP1muRl3B86Y+QXrrTBPjsygOs3B2fNpNVhH1parGedhAUR1
         3+EB4sENibceOK5PDTtxgEq1iRQuLZ+2JoI+SDQWU56H7yGJePPRf9yaCktvC0wl9+2i
         klbisoyZpyOcRAkRR4am7204AjwJ9nchjlsgf2sNDSjNXOwGI2mrtWqoLuY+8U58K4zi
         8oJfNxX/Y66i2B/1D8f+LHHA7txzVPyLopv3jcebOM5y6VXxKQvk5sLCX8CE4SYgafZY
         XjSg==
X-Gm-Message-State: AB4q+uEEXVHvdMBvybeB9WwxoU6iTqQ8rAptaltnf3RoP1onZkGDeGmn
	fwGRFmdEbHOP6kbnh127HM8ZfFzty5ZkZd8b84enXGzYa+lccBvl1Ukk5HccnQtd2CfXcB62JgR
	RJGPsjLgDlSPL5gVkn9XAFoIopVZ5MGR4A7IVBi/XgdMgsrGquv50gyU9YqW0Xo4gCWpYlxjAgv
	AR+9+1eBEWn66Fap710QFjUYR5xcIQ+a4gUhBeKa4=
X-Gm-Gg: AZFdTZf3NJdpUDChM5Zl+B/qimlqQryAf+3hfYi6wMQIW6gGMQTeOWt+O6uVnm0hMmn
	mh+opGmqHesDZHRJ1pbRCq/sCjJOIN+qhePGqiYzvP/h9pYXxGx80cKVIQkrhyaMKqnl5WsB37k
	LotS8WAYRpHn30aAV1P4E4GiGpNK2UwR2+MVIvHTVT2+3OUnFmmZBpglBcL9gWQ2XFBHIt
X-Received: by 2002:a05:690c:7107:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b7d8a52229mr15247857b3.104.1797573465648;
        Thu, 17 Dec 2026 21:57:45 -0800 (PST)
X-Received: by 2002:a05:690c:7107:b0:8b4:f1a7:4190 with SMTP id
 00721157ae682-8b7d8a52229mr15247817b3.104.1797573465203; Thu, 17 Dec 2026
 21:57:45 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
 <sashiko-outbox-276705@kernel.org>
In-Reply-To: <sashiko-outbox-276705@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:57:33 +0800
X-Gm-Features: Aa3M54o8fcdS6-NLClNpb4z0ZHl2OPPQIXv2WDFkGvyGS0upB4yaw6lL-RNy-Og
Message-ID: <CAPTcHHRE+5Ur3nrxB3qNjo3-Mv=FC5i8vBb2dVDFVoFRS4OfRw@mail.gmail.com>
Subject: Re: [PATCH v9 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: fSR_ta9cx8YdAnpmA9s4yoMHSdypq7OZ
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24cb5a cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=_mrioS_STtNnMOay7dEA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX9Vnz3W92ScNc
 rniRThuK53ntwtdBmhnMGuRldca3oJclZo0nJvpvB1rDOb47kuZm6sCP05f+Ar1EjrghYRpG3A7
 dFdh7lIPUqH38nlkicw0w1Lrmkq4Qo8dLx3Oao//8fFdGyRy+BDNpJTRNhq5Z/n13j9ZdeP6J+y
 5ClMa8VzLP3JOb8fsfrpiLe89pcjEPqkjE/47j9Dcd5hjhHYbtisEdVBCPuxBmVsgqBkdIq9Ian
 aDL2/VmXO9+OpuRql3yVYTKnoMDawtI2Xc/2SGdXIuqj/gOcGXmpo5X8Ixfsbef2HOk1ueX07QY
 2zPckCGHCqx43cqemiMVCGISl+kTnqlXQ+8UqJXGgyPIaN7pr3DXTZam8Y9d0EsRwjFXGalLESr
 Cr41U8/dq27XfdvMYO+x0v19LcPiDC8oZfS0HOr8VsRI9lOfydbu7GL8o9xoAbLfwXesBVHJilw
 4vGSHWBiqUK9/GQ9Fbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX05E+8F6541fS
 FiexnBoazote6f8QdisQll71WvjAYSJbNX5gvfRqDHzuFq15NphS9rVD9uqWe/dHyUl/mcmTUDx
 Zm30lP+akcTmVTzNEzKyJZFJsucQ8vI=
X-Proofpoint-GUID: fSR_ta9cx8YdAnpmA9s4yoMHSdypq7OZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023

On Fri, Dec 18, 2026 at 12:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
>   module unload
> - [Medium] nvmem: qcom-eui48-addr: TOCTOU and unchecked reads in
>   qcom_eui48_parse_child()
> - [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
>   DT ABI split
> --
>
> commit c14232d775ac948c6ca1189c934643b66b2ebb18
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm EUI-48 address layout driver
>
> This commit adds an NVMEM layout driver for reading 6-byte EUI-48
> addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
> to select and compact non-contiguous bytes.
>
> > diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/la=
youts/qcom-eui48-addr.c
> > new file mode 100644
> > index 0000000000000..d563193ec6b41
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
>
> [ ... ]
>
> > +     if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_L=
ONG) {
> > +             dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer =
packing on %u-bit kernel\n",
> > +                     child, byte_mask, BITS_PER_LONG);
> > +             return -EINVAL;
> > +     }
>
> [Severity: Low]
> Does pointer packing create a 32-bit vs 64-bit DT ABI split for
> qcom,byte-mask?
>
> Because qcom_eui48_parse_child() packs byte_mask and the 2-bit
> byte_shift into info->priv, masks with bit 30 or 31 set (>=3D 0x40000000)
> fail probe with -EINVAL on 32-bit kernels while succeeding on 64-bit
> kernels.  The DT binding defines qcom,byte-mask as a full uint32 with
> no 30-bit cap, and NVMEM_LAYOUT_QCOM_EUI48_ADDR is not restricted to
> 64BIT.
>
This is true limitation, but as in real world usage, it is not
possible that the 6 bytes MAC address would be stored in a 32 bytes
efuse span. If so, the SOC designer should really re-consider their
product.
So to avoid heal allocation to store the cell parameters to a priv
pointer (which may has UAF risk), choose to pack the info directly to
info->priv.

> [ ... ]
>
> > +static void qcom_eui48_parse_child(struct device_node *child,
> > +                                struct nvmem_cell_info *info)
> > +{
> > +     u32 reg[2];
> > +     u32 byte_mask;
> > +     u32 byte_shift;
> > +
> > +     of_property_read_u32_array(child, "reg", reg, 2);
> > +     of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
>
> [ ... ]
>
> > +     /* 1: validate all cells before registering any */
> > +     for_each_child_of_node(layout_node, child) {
> > +             ret =3D qcom_eui48_validate_child(dev, nvmem, child);
> > +             if (ret) {
> > +                     of_node_put(child);
> > +                     goto out;
> > +             }
> > +     }
> > +
> > +     /* 2: register cells */
> > +     for_each_child_of_node(layout_node, child) {
> > +             struct nvmem_cell_info info =3D {};
> > +
> > +             qcom_eui48_parse_child(child, &info);
>
> [Severity: Medium]
> Can qcom_eui48_parse_child() read uninitialized stack variables or
> unvalidated properties under CONFIG_OF_DYNAMIC?
>
> of_get_next_child() only holds devtree_lock per iteration step, so a
> concurrent overlay or changeset can modify the layout subtree between
> the two passes:
>
> CPU0                              CPU1
> qcom_eui48_add_cells()
>   for_each_child_of_node()
>     qcom_eui48_validate_child()
>                                   of_changeset_apply()
>                                     /* add child or alter reg/byte-mask *=
/
>   for_each_child_of_node()
>     qcom_eui48_parse_child()      <-- unchecked read / uninitialized stac=
k
>
> Because qcom_eui48_parse_child() leaves reg[] and byte_mask uninitialized
> and ignores the return values of of_property_read_u32_array() and
> of_property_read_u32(), a missing or altered property produces
> stack-derived or unvalidated offset and raw_len values.  qfprom_reg_read(=
)
> does not re-check bounds against nvmem->size, so reading the cell (or its
> world-readable sysfs attribute) performs out-of-bounds MMIO reads.
>
> Validating and parsing each child once into a temporary array of
> struct nvmem_cell_info before registering would keep the two-pass
> behavior while closing the TOCTOU window.
>
This is explained in detail in v7, paste here for reference:
This concern is partially valid. Previously the implementation is
"Validating and parsing each child in a single pass", but got below
comment:
"nvmem_layout_register() returns directly when layout->add_cells()
fails without removing already-added cells, and nvmem_register() still
calls nvmem_populate_sysfs_cells() even if layout probe fails.Those
leftover cells then remain exposed in sysfs with read_post_process
pointing into qcom-eth-mac even though the layout device is unbound
and the module can be unloaded.  Validating all child nodes before
registering cells avoids partial registration on DT errors."

Then I changed to "Validating all before register" mechanism. So this
two mechanisms both have risk. But current one (Validating all before
register) should be more safe because in Qualcomm platforms
CONFIG_OF_DYNAMIC + DT overlay changes in between NVMEM probe and
modify layout node almost never happens, while partial registration
failure has more possiblity to happen(e.g. a consumer defines two
cells, one is with correct format, one is with malformed format). So I
would keep this "Validating all before register" implementation.

But the partial registration if nvmem_add_one_cell() itself
failed(-ENOMEM) is inevasible, it is the nvmem core issue,
nvmem_layout_register doesn't do cell cleanup when add_cells() fails.

> [ ... ]
>
> > +static void qcom_eui48_remove(struct nvmem_layout *layout)
> > +{
> > +     nvmem_layout_unregister(layout);
> > +}
>
> [Severity: High]
> Does unloading qcom-eui48-addr leave a dangling read_post_process
> callback on registered NVMEM cells?
>
> NVMEM_LAYOUT_QCOM_EUI48_ADDR is tristate, and qcom_eui48_parse_child()
> installs qcom_eui48_post_process in module text on every cell.
> nvmem_layout_unregister() in drivers/nvmem/core.c is an empty stub, and
> neither nvmem_layout_register() nor nvmem_cell_attr_read() pins the
> layout module, so rmmod succeeds while the cells and their 0444 sysfs
> attributes on qfprom remain live.
>
> Any subsequent read of /sys/bus/nvmem/devices/qfprom*/cells/<cell> calls
> __nvmem_cell_read() -> cell->read_post_process(), jumping into unmapped
> module text and crashing the kernel.
>
> Reloading or rebinding the module also appends duplicate
> nvmem_cell_entry structs (leaking of_node_get() references) while
> nvmem_find_cell_entry_by_node() continues to return the first stale entry
> for DT consumers.  Separately, unbinding layout->dev via sysfs while a DT
> consumer holds a cell clears layout->dev.driver before
> nvmem_layout_module_put() runs, leaking the layout module refcount.
>
> Either layout teardown and sysfs module pinning need to be implemented in
> drivers/nvmem/core.c, or NVMEM_LAYOUT_QCOM_EUI48_ADDR should be bool.
>
This is also explained previously inv7:
This is pre-existing nvmem framework issue which also valid
for U-Boot env=E3=80=81ONIE TLV=E3=80=81SL28 VPD drivers. If this need to f=
ix, better
to fix it in nvmem core rather than change this driver to bool which
mis-align with other drivers.

Best Regrds,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-by=
te-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D2
