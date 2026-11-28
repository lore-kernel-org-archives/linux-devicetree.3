Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903364;
	b=lZZ0y3z+AT17Pb18k39hqNOrF+uGm69I7stlLzktCAq7iBzTBDn0Iwu+Wo2hvzs3xYLm
	 lrekl6Ww92u237KvJn9JZWSilyUBu4jK3amxFk6ijqCjUcqAYMlD5WCeeFWqz0S0TFBcT
	 7WK6W5h5p2Kt2cCMCffXzgPahaN2s9e9XXbTf5ZrF87dBTUj8SyyGemPtPiYQfSVV0jGz
	 duUft+9yKlRwrUX1kyR2l1Oe1WJFDBelkVVifqwb4iUIoaDTsVSCsdPhT1H1VYHvxfGUE
	 QdqqYOFrCJx9AorG09v7DgX3cKWqkt7M1J4ezzpttAPso5gD/4+igjbV/OX2Y3J+0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903364;
	h=DMARC-Filter:Received:Received:X-ICL-RepId:X-Suspected-Spam:
	 Dkim-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ:
	 X-Apple-Category-Label;
	bh=P10oW3WWixHdGJvDnDpwh36V70sxIWGwxjg/RQIlyAo=;
	b=RqDrWz65GptKJxDkcop22LOkDtvnOc/hwm76+AElveU7qDC8CT5IcmayfZIAA726021w
	 +Upjbq1t4Kt3JGZ9C1/6CzlpVdS5Wl/+s74PzNdP8NVSzI+HoY56AHgDC33dO9UBqw133
	 JJkRvU/MjabOQFz75c13TJ2Q6BsjBh0MecqKoIth8lvuegs+K+7JIOF8KIUdTCHLfZ1+0
	 7Ni2gW08Llrz4kBI+jtVXeydAqD9/FLK67RM06NdrZb6wQPEycXpCYrsgqacRC5Lio+Sf
	 0Yewj3HYnhjEHzMl96NHpKKQFNBpVsd1UAT7QAKUCQKFJJLP0P77w1Qk9NYPe2aKuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=B0T5jIt8;
	arc=none smtp.remote-ip=57.103.77.28
Received: from outbound.ci.icloud.com (npq-east2-cluster1-host1-snip4-5.eps.apple.com [57.103.77.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315E5606A6AA
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315E5606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=B0T5jIt8
Received: from outbound.qs.icloud.com (unknown [10.168.160.109])
	by p00-icloudmta-junk-forwarder-us-central-1k-1 (Postfix) with ESMTPS id BF94A18003C3;
	Sat, 28 Nov 2026 22:02:42 +0000 (UTC)
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id ABBE61800221;
	Sat, 28 Nov 2026 22:02:39 +0000 (UTC)
X-ICL-RepId: 01a2242e-8a92-7a93-a5fc-cbe28c9eab17
X-Suspected-Spam: true
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903362; x=1827439362; bh=P10oW3WWixHdGJvDnDpwh36V70sxIWGwxjg/RQIlyAo=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=B0T5jIt8Jo0tCAoi0FZupUawS+auSR4o2VWXXh7qaScO/VSawBqOFb9sN9afN/0gsKeXYdXBOZU/ODe4p0YOdAuNM2CHWCtQt6jYDEH9LKBK9MXQDqw3ymN6DrUGBVZgLk3TX7vPG5U5llYcHXtQHfTjFN7CyLgboPD9U4N86foywg7aXcSPXPxQbePGB/EmceLtQy815UdiSvxEMnDUwVNggYmBwdvjPB6NuPslt2M2lcXiJfvzRItSupd6NU80sSGGBvzBBib3hCZWx/7Kp6/oCFZLpW38cfYYwS7wDh3+1vqqEzSg8siXKkXrmkrROGozLngkX+01uAxWAR9CcA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 7F983180021B;
	Sat, 28 Nov 2026 22:02:37 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:24 +0100
Subject: [PATCH v4 05/17] media: v4l2-ctrls: validate vp9 tile_rows_log2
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
Message-Id: <20261128-avd-v4-5-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=MqbHeGae c=1 sm=1 tr=0 ts=6b0b4f81
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=v3ZZPjhaAAAA:8
 a=mnN5FkZJt-l4fVni7N0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX8gq8gteo+FZ/
 rzwmPKnmThHDGwJiENzDQt8k8Krnrlzd/6dvFYEosnKZcM7z+VO2N4FZnIiD4pqFvVrw5eMYOPe
 iBVM6XmipHa7XPzDNKckqaIen7SU4kIxz1gAFGDAN/Mhgrxa7O1cHMLoCEk1LjFbNMY/Ij9Uo7C
 hgxZN57WGHSESV4vnq7lSBQOShBwsPxS5Y7jHrkJqvi+AXD2gj/yUG6RX0eN5LnHkuk4Tg0jotQ
 u/TyjDALoxBx2dC5HnvA/hGGVc+sxheyAQmmbmaM0oHTsdY0UE07a4HOSeLIeFWK00ikOEhl0HJ
 VOvv0f6XgrZmLCR3tC3Lq2+UfThEyRhZALV/6jTc02BORbVN9lkRusb0Bwizs0=
X-Proofpoint-ORIG-GUID: V951RJogZremjKuCeWz4DJ5kLzfB6d8i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX0K2dsOgiEEbD
 vJJH6612SLhpgMZzjCf97N8ucGTAG0LEQuNAUE0e0eCc/6cLR8bGUn380tHK/PtlHEVrHz/3AAt
 43/wHqZCYlpmTQi2sgk661JkPHgswdY=
X-Proofpoint-GUID: V951RJogZremjKuCeWz4DJ5kLzfB6d8i
X-JNJ: AAAAAAABY9fFqEFyo5bZLSRBo1DL4mB7Zting95jNd5vvkw/a8XrOA9TvkqIqTzc8Ae8Qp
 XfHJ2ASB2K5rKu2PLR7lgZV0B9gSDc+vDzJHvgssw249PGTcA47y9By6uTygTe/cNu2C3p
 kgMFRTL7del5ay9IVd1L7TowVzcmKITMUIPdbBoMvDSVKZ8PkSpkedLBLOLCgaarCWqrTu
 qRMHsEfPzCgLEOFycdDHFjXtxrwrWIShUdpjTYr9CsPj4fVpGyvDMYScmloOK5J1b25rrl
 J0nz4dFz05sPVmZ0CmVYvTNDWFp4+WfSPkkgtgx2Lb9dz+repjaOR4cnGITw0n6N/SETa0
 P8b8snusrepgvUeqkbQpXKeLjE++0hVUPpC0zBkcVqNYcrSPa7YC2XfV1stHD9LQ/tSAKS
 z4YYuu+7FKSm+MZxbq6moIHfSu9tmVF8O/qXcYeVmkybTLXywXu/5tCkoeOLpOsNLrpP1N
 pX1M/nWBmVO5NT4Y8xrtP02KsLs6VFnK/hn2Lnme4INKQphhtCWBxUPDOtH5/yOQJG+iSK
 qWbWnsc1sktgZ66+ZxCsOaLsrmgVZ3+lqdUgmi7fPkh8lgjbDNQ170RRZoY9M4/olgOJu9
 y0eqNDyES14yXpQdx1n16Id1YVtlPK313MfImEj7aGjDRwB9OVKaVjDkF15X4eD40ZdyJl
 Cxv1cQBhfaK1lGgiaIbz2EpYQA85dlw9cr9z3NYrrX9oEDAJyGoQwGZXKSygZhTfhEkdq7
 ek6ezaJyhnGGDxUzcBAXa7+GkIBslB4HwoxxtP0fOS3PMi6YnmgkVH8pVaMobq5gQz3a/2
 Q2GeHEQc5bvTIzFuuzuhZX3DiAtOBeqrAtkkJp3fnOWxGZ1YUuxL/3Qr3TxGE2xgyNKFYu
 L14qyqT7imXvS3Ry+djEIcd0eZok7RRK/7W2s1S+8=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

tile_rows_log2 does not have a maximum specified in the spec, but it can
be derived from 6.2.13 Tile info syntax:

tile_rows_log2 = f(1)
if (tile_rows_log2 == 1)
  tile_rows_log2 += f(1)

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 drivers/media/v4l2-core/v4l2-ctrls-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index 6ded78ef7b0f..5261028767ef 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -644,7 +644,7 @@ validate_vp9_frame(struct v4l2_ctrl_vp9_frame *frame)
 	 * According to the spec, tile_cols_log2 shall be less than or equal
 	 * to 6.
 	 */
-	if (frame->tile_cols_log2 > 6)
+	if (frame->tile_cols_log2 > 6 || frame->tile_rows_log2 > 2)
 		return -EINVAL;
 
 	if (frame->reference_mode > V4L2_VP9_REFERENCE_MODE_SELECT)

-- 
2.56.0

