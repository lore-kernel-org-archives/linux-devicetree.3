Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811177;
	b=t8URKbeTF2TzRu+O12AXq57zMe1GHgji5tl2rmkyb8pJMLywJd5ldRYR1gAvK73xXdYs
	 Xd7sDV0tjaG8CKAPQ+rqzkIaHa8h9UMHhEIeaOzLNGSSS21V3fSxDzbB4Hfza5K1t/5zI
	 aq48kpfHYR8+YmBGCkKzWTFP1D0aprCtBJMN5ReQKD7NqEnwwhWE8eCXiJQDrYxLfhoho
	 TzqCtNJPP8cQkJ2/WgQTfA6MYYOKsNeQ5awNFqEToE+v/wETZj92fScZezbd2yAys0OjR
	 ZMCN8SHpckSgsFxA+KOD9+ik0DTAZWEOnQkkspIrcOUzCxx9gAZ2OssKgSFFBPooVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811177;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=NrBeWmOfysx8k8GE4Kvx95xqA9GxJ5Af24Sj6hUmD06ADoLWnpuaS54T8m9R3K2oP1Eg
	 h8WE7oEZP1ECVO2zmz3uyRrvt4FZtsFN06Fzfc48V1XsbB7h1NVZfX/3WqSQD1/ZSRrHX
	 bW5fYPBhT21R8LkPsAN0pwCfo3hsUoolADFCe0JLSYYVkku/hf4ywpTP/7FjyEEhX/1jS
	 e9Ied86NnU0e/iJN/0ZnOPmWmiEi2IoootEmzFSVbR6BK4Kw9VzSKoJfsTbk/wHgNy+qN
	 nS0FyUq58s3oexhGs335qdeOfM5oMi2Gk7e19I96SUYr8ZOvgiS6uxqkbZv3MDOgSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=AEruL4Wc;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C672A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C672A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=AEruL4Wc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811175;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=AEruL4WcKpI93mFiikA0Felk9vYDTNV633yYchj76a7iOf0liO83sEqDx/qJ+PNo
	bEGSdULhLQpkmOoJ9LDoDroscDBTx8xMs7Pwoz1Lm45K/MT8cMBFjg+rsGQHPq1iYb2
	DuIAmaKXr1rlfJbBKbeVzEnMQHh90h87YrJR8P6A=
From: Customer Billing <support@mslogicmx.net>
To: devicetree@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4ab70e-e14f4b5b-6115-4524-9c53-7ae951cd06b3-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:12:55 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
