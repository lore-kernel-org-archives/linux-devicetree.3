Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260278;
	b=b9XPfBwexXWmogKPAb4SAFa0ts1uQQMdPaVWP+Zx+8E4rIeX69y9xPa6VoDHeGk6Xhqy
	 e/BGFybCAdFEFbX9Nobx9K1ZwkYfgImY2lE51HgQ68RrzXVqqKusCyCnEKM6pMxSTj9eu
	 yWJQ3pMJPJU1HKaWbdh66y7wT8u7PCIr03PIZqGJEB5ZFlW4Ppd+E5kCS6SnMkg+4GYUC
	 hZ0zEizZ1FaftSKkm40hctrp5S0GhUXPKZbLBvWXPbtd8CFbBdlDshqVw862LBcU/GPpM
	 kU16IgM7vCUlE9zBW3Xv+yHt0+Gy8GMA+dqwTvw2NOwqXv7pV4sHfT0heShjOsA46Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
	b=j+JBy0fC4dAkweAdy+q9NEhJUFR5FQgvtR9KQyL7erHsJWJBV5yG25n7cY81nkMxx7Kp
	 FTbLuHwE3pqiP6UXpXT2/KFpctqcpbWUWkkj1tciBQk7o0ugRy2/m0ZttG6WYXY1gDn/5
	 iTo7y4SZgKhgApXJrP+NizGYVqxxcPhXCbKh8WvRU8MFmi70k/DO2cx9Xyau7Qv/rnmLj
	 GYpTC1HSap76SQjpyaJ9ph2r1SyhAPGPAO4wncy0hQCVqYZIe5/5CSxLN63u6UX56AzFV
	 NUMZc+/iDpDXNnShUL4vKanAa9W2foPUbsXQFa7il88LyQUBPynwl1fv9suT/oUhc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ebH7X/C6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GAmfr/31";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EC6606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ebH7X/C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmfr/31
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjwDc2297452
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=ebH7X/C6LPTqJ0v1
	CCW4lBw8PGPsfodWvssI/UuL7nXIn4ep+WWMDDddo1qZvVxZXP6dd5wwYY/1fjTF
	/2ctYmudPmSFwmKYRz9UoFAfurJmuO2ZKQ83/IDEukXW9TMW1eDiOp7tAAKJ6CAZ
	031Vj/p56uVqZHnYMh6xwwao5qr0VdVxfHsD78h34AWWsttwknzk/PGelc/lqZ/a
	6nIBoSH0432QIZOHXkdJxZs3Fops/d5C+q2V8V8yotG2gXFwNUTgduCTYeS0XeZI
	at1I5HQCg6Eq0kxQUY/kvVT0j9qmh0yM+qz6sLKevXSlGu+5vwiRE7eH2okgUFbX
	Q3ljFQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu988j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4524452a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260276; x=1797865076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=GAmfr/312OGSJwaxa9oz6T93Fl/kpULxPO01ATbpTJe/unI52Cig1wiz30xfPBBLQV
         eV94nK7tVxa+MHKzW/mB9FbcnE5cqTwB+3oVQtGUg8Z924zbolAQYCUL9/p5au0vXmQE
         jYb58LeZWzxJyCQLFUNS6Q7OYwHVgxLk24SpAJ1UGU77oGN8FqIcH384DoV6c+NgowQM
         we7ugVaFIQTILquoJ+bENe1Rtm9/VpEnNl+FaYXXT1alNFYaLZv9ywyxWGnP9k9AVrYa
         2acjlcJlXy5XnN5RmeBYIpdntf918fhUF4lpKPQ88lBTyPhP6Ic6L+tGkZOgvLcBXsn4
         R3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260276; x=1797865076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=afozBX4zufIBOvXiLsL+GGAuu76ZW/Jt3HiBaTLrOwg9Q16US/cSnYOsWeK1Wmyfmn
         X0QkbYNM4awhEagQhn8C2jg5mYOcP6tKZas1cOdL3Cp9NkQCRdL/SqKGq6ISd6Xquxyr
         DXZxQGjfb8waWishP7Ehvp74rt5tccKmMPjslsAoGl/XzOOP6rSMPePoR0PtBQXKRYR+
         EPx9zEQAKD14TZTCZr9jvVah0iI5isSYc64ue8uXZyN/7ga9deC3rrKp9dyHFSjZuItO
         4vfgE42PwNygRRUVaWtV2RF/fKbETCA+JSjdimN+y4jD4zHPz8Tuzs8hsh2Y+PBgmn3A
         519Q==
X-Forwarded-Encrypted: i=1; AL+hErGdEBlZIb03ZuPBlMRv2Gc0dIEcQ/BCV8dbOvFbLEXuCctps5ZFtuJToYP3iG3oF2uMaxRg6W8QYkbz@vger.kernel.org
X-Gm-Message-State: AB4q+uGBCNQOL5TzEPrkBr+tTuExsWo+CJsx0UEaRE3sujmacUiZ+x/J
	pdI8+GIcpPMb/faRzhWHb2/GmkvBMXwOxjIrl2xevrzgWDORU+zRjbklAD9LKcAVW52rcS9GMlq
	UXT24FjqlkcAfyhQmGm3zxkRZkY/tXwsI8EEC10T1PwvQxk55t2BIiwz8mWlMW43Q
X-Gm-Gg: AZFdTZcUepdPruYEKq3sLxiyxWMt2uSfOyvJTXdCC/UNDuS22fxVf/7Tw418Dd9HhKY
	ZAi2GM4AS9t7UKKYH7nvUB4+j2aH1NVWUr5A5jlJmV8CyVp/ZccqDsfUFW2IbLkRlIocrzyrtKR
	T4KjSVoX3MHGHh6UTY3n2wqZL3uBq7Lu2wIfWQHkxtll3Dzxid3TH/igZ4Ydc3pNl4bMXruSF8C
	+Qlv7bOYZQVhnO7heI1W37L1loD5dOixALT5F8H80MAszo81LZ/5HXzkbev9gqI5hkZ+QckL+ex
	qXrWdwM7QqrY8ZYgemnAgIr/unaycrfFLRXvoEuToiQ65DXKXmHuN15fl85dB7BNbMaS1YqtA9k
	LWM7TQDF62gUsNYLvp6t98zN2939U5XNuNfYDV+82zg1eE54e7ynH961ydaZS+I8xaRLpQNMqTz
	zJHtOTHZtjDj3f3QEw0yBU51yds2lt4dtr
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478196a91.19.1797260275756;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478144a91.19.1797260275106;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:54 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:30 +0800
Subject: [PATCH v6 2/6] cacheinfo: Expose the code to generate a cache-id
 from a device_node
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260233; l=2378;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=cuphFizeBCUAPOmTA5mjgloZDLbPkPyZqyfKN0YBZdI=;
 b=qvXn/BMx2UKVrQWhfXVHeVK0438RHCXj1hSqTNBQmPoL1NSOuHbz+uS+4tqhzi2HEeq030u0Q
 lynF3vV51oRAG4Ez4Kwzfom1F8ncxJiAVgY0WogqXy+9zp/ydNRMS5e
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6kRYeBJsgTC6
 E8ue1RP2rjWe9N4hBilIX5p5aOYHRlmECUA/1KFsZpSrrnFKuyPypXYXvqLAZWT4teNkvMkc0hj
 9eNheLU2ldIV1ounauUF9VYRsom3CT5OKQzwMM+k0nPX8ZMa7+YF/IcttudCRZKXqqAOD104BAw
 XQe7IDGxzgFZK6C2HgR+a2cJP75rWahdbx6yD43xQDkd54WNPaxdDclHN+LroIDDfNFv3unsPVz
 7/20W1cLphbkNEMp0oiT6obpBKp/adoZcuKzb44sUnqM2l2QFm4WOCfrWTYwGDMVt1Hq5rjiI1R
 qsJ41Yj4uourVTvxyNr/2Gb/ZbTEy1rd2AAZPg6Ex1/J8PlW/kyG9IXC7dEE3dIra0ZTAP9/TG2
 esHDJn5YDVW7VWuAFSs7P/8DVRpD5Y7vLRgl+LC52Gfqs1t6jym6f9KOi5JKAtgHZ9SmuvUhSpb
 QFqqqtfhdvEauE+k3cg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2003f4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=NSEGM1D4AEf8_kYA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2UMQdz91M6SPgPM9X00A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: Q0adW63JE8oIk7JSUp8V6oS1_K4nRi60
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxToz6C+LFAxQ
 8LYdPlbvFpZoDOHfJn4qpxicZ1nnxN/1DIdZu+4psNF3CQwTnspa/w2pVJvGeU52cWgjlxkKsiU
 l5W/Ddp7rnTvTOFf/sOHp7o4wxBKSRo=
X-Proofpoint-GUID: Q0adW63JE8oIk7JSUp8V6oS1_K4nRi60
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: James Morse <james.morse@arm.com>

The MPAM driver identifies caches by id for use with resctrl. It
needs to know the cache-id when probe-ing, but the value isn't set
in cacheinfo until device_initcall(). Even after device_initcall(),
the cache-id is only available if at least one CPU associated with
the cache is online.

Instead of making the driver wait, expose the code that generates the
cache-id. The parts of the MPAM driver that run early can use this to
set up the resctrl structures before cacheinfo is ready in
device_initcall().

Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/base/cacheinfo.c  | 17 ++++++++++++-----
 include/linux/cacheinfo.h |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..a4b10f3a9007 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
-static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+u32 cache_of_calculate_id(struct device_node *cache_node)
 {
 	struct device_node *cpu;
 	u32 min_id = ~0;
@@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
 			of_node_put(cpu);
-			return;
+			return ~0;
 		}
 
 		if (match_cache_node(cpu, cache_node))
 			min_id = min(min_id, id);
 	}
 
-	if (min_id != ~0) {
-		this_leaf->id = min_id;
+	return min_id;
+}
+
+static void cache_of_set_id(struct cacheinfo *this_leaf,
+			    struct device_node *cache_node)
+{
+	u32 id = cache_of_calculate_id(cache_node);
+
+	if (id != ~0) {
+		this_leaf->id = id;
 		this_leaf->attributes |= CACHE_ID;
 	}
 }
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..469d490968ac 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
 #endif
 
 const struct attribute_group *cache_get_priv_group(struct cacheinfo *this_leaf);
+u32 cache_of_calculate_id(struct device_node *np);
 
 /*
  * Get the cacheinfo structure for the cache associated with @cpu at

-- 
2.34.1

