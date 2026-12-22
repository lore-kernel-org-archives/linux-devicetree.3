Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926441;
	b=WfteF/JfWZnUsvqiokdbJurxaQxiJ3h/1pjOQHNwM4fgBmns1+5VdNWFIYzcWa6YbqtP
	 b/9mYifOe8Dc18UgZMgwz+gZynRUpM9vCZWFzlOhJsRKT1y9/bkiThSwOSeWJ8jg35bej
	 uRyoCw9k2fryTFtwxVOXnlsYce8Yna6FOzeo2AFyKE1zsRkgiHa/YxfR71P4q8eVhSAq9
	 NO+zN5/jQHvumqgLIQqe+L5DSnVE1pm6VLhxXnBRw8pfFJNTxJNmlCnIGzm28T0PiXSQA
	 0l2B5COFgjR9rBrYiCcOg9VuhDYM4LhNFsgvmFmwjr7XJmOxbFl51tPPZu/xayB3O3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LvzY5+C9yeuek/X3C/0JEw/n3+Enuvxp+azUKXoP32c=;
	b=wa2ielUOd0kNnmDLNMCJcXPUq0lL9aBwBrajVaiND+Df/hCAGAtcmPzTTYCdF2CasOY+
	 72aOmELvQc7lnvgB0eSnaykPNr9ja4xOfizYiaMV9t7GmXiGNI+wG8T7uO/2r77jb9OA1
	 1lm8Fe37BF0AgJ+0Uy61m0FWcO9nJjdlaesHtmP/z2lr9xpzhI3C6yg6EtbRdiNIMK+p0
	 qVqzNb1jZL0JCzlZZgRhx5bMVmoW1xuKpZ0qWENJq6syV4SgzRgYPsOt/IoGyKAKzjQ2h
	 gGRGdWS1ZhpqmmecDJaS+Kgy+m8Etbwwhz/3TrLFB8VX/A3B8Dy+ZRTFoxTzWQQs2/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH+gIpTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113F4606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH+gIpTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915821F000DA;
	Tue, 22 Dec 2026 08:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926440;
	bh=LvzY5+C9yeuek/X3C/0JEw/n3+Enuvxp+azUKXoP32c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WH+gIpTgKdLIIV02dflkAg2A5ykOWOp1y2hfa5g65JgAjlfFeR/sEu9x5v8mJAvCt
	 JUH0xitHqkZls82kHqO1J0cwCsNdnQ70M5sPFka1fhtE/Xgnnb7QMLE1qB8JfZLS1P
	 fKu5C1Yca8i4iDswYtcVVUdyjJtdaoPug5YEDHVxuAHtWRlqsGLf9FDhxwTRDy0ieA
	 mqwiMCwTtBwQuZ+zY3T5tzSCFvENzlR9twEafBXBKdyTJorOZLM5HvKywDRKvpOGBt
	 c7pjyPXf39IJJW5aTGEjwAJSKlwdsT+FTCCk9sYZOEg8xcg3hH4nNlxxNpKyyDC3Sg
	 8EmRX3GU7iQAA==
Message-ID: <sashiko-outbox-283949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 06/13] media: mediatek: jpeg: fix buffer state
 update timing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-7-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-7-kyrie.wu@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:00:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: mtk-jpeg: missing Fixes trailers for put_buf() reorder
  fixes
--

commit 007a47e6d75387a08b774b8aa49cbb48ea40463f
Author: Kyrie Wu <kyrie.wu@mediatek.com>

> media: mediatek: jpeg: fix buffer state update timing
>
> Publish destination context and frame tracking metadata only after the
> decoder has selected a hardware core, resumed runtime PM, and prepared
> the destination. Publish it before arming the timeout or starting hardware
> so completion observes initialized state.
>
> Restart the reverse scan of the done queue after completing each
> expected frame, releasing consecutive completed frames in order.
>
> Fixes: dedc21500334 ("media: mtk-jpegdec: add jpeg decode worker interfac=
e")
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>

[Severity: Low]
This patch also fixes the missing break in the done-queue reorder loops
in mtk_jpegdec_put_buf() and mtk_jpegenc_put_buf().  Should the commit
message also include Fixes tags for the commits that introduced those
loops?

  Fixes: 7915282498e3 ("media: mtk-jpegdec: add output pic reorder interfac=
e")
  Fixes: 841a58decd87 ("mtk-jpegenc: add output pic reorder interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D6
