Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383794;
	b=ziQuEsK252szBft/Zf7ypOopeV8HrxpM6DnhOHa52Dp/eVgu2Qmy3hcnsW4V1yDNmyyk
	 Y4zLBryKrol36ZcgwunEUoS2m6hWn1CnScoS+KxCBf/1hYKWcrhi5+vqMYfGCn6E9MziI
	 PQq7RbxDWnFQVwdEHZ0vOXpkPt+Dp3Pp7YT53+FRtMyvm4HT8udIBTU4z6LKmcvoYsr/T
	 KLkZg4eMvuHfYl6juxS/psFoONj+cI9CdOEtVz6jTyAFbHZxnyajyv9wi+AVgPabohOFi
	 YZ6+GpNDljiYZFnd8LpvbA1UBSjqoN2UeRo53J/r5lpPgk8ir4CwYrGcLxn3KsRzqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITI8BX6mfvXZtZCfpiPKzg9lHWWIq+H8v8sdigRXUEg=;
	b=M3aU01ojdLBr/WXGZrh8q0oA/fJyRjjsTfsB+09DcB7/6e4eeLRgac3cFR7GrQ0POrkT
	 kX+RxoSSxu7BW17VZCqUqEN1ADNPFzfNB66XnFYBvrWcF3Y5QYYqq2lDMAmskD6HFcrOk
	 D0UsWuVHgDp34FcqKEanGgJeiPfT6iLGQI/YyLBpw5gZKoNDrMFyTV+p0ckISeEbEhq35
	 Q3ZB2qCp3tuWpHtncbDdbsdhQpKm6U6715v4RgC61Q4YmPxOwVskhffw1VeJxu+HDDvGZ
	 JXN5BhI+8qEXxaXVeuJcQo+s7/TQoF0XmU2I/QDfSqI/0zun4otExQStPXbvZ0SURfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TyfnHt/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F31B606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 15:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyfnHt/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41491F000D9;
	Sun, 27 Dec 2026 15:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383794;
	bh=ITI8BX6mfvXZtZCfpiPKzg9lHWWIq+H8v8sdigRXUEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyfnHt/egz4wAy/lcSRr2yuMghwHZ9eJrWMgIq+05KzApgenqjZxvT+QrX384GFN+
	 rez2A4Ptu0kUi9laPvttiDVRJZDmU0DpE6px3XkHGOXY6PJPMI9QbTwnwr37LB6/Pq
	 5n1MeDi1Z3apRaG9FrQMpzVQ5yY6LWynKdMHXa5Wy1T0MeaBQmGzqXuA8y+CTMb+NJ
	 HWTuv3AoUBAIPjG49bAoVWVzE0vuHk0dxxp2jSWZrzbBoU+0bJbfMAOlNKZVkEZrOI
	 sb2AVRaOwIcflSL0gXyBkOjtPBOiJiTtiieD558RKGk7pYJ1ufoMFeRqGQcRnlIXeY
	 Hu0zdbxtYTx/Q==
Message-ID: <sashiko-outbox-289622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] sysfs: add private binary files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengfei Zhang" <zhangfeionline@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227145312.71222-2-zhangfeionline@gmail.com>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
 <20261227145312.71222-2-zhangfeionline@gmail.com>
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
Date: Sun, 27 Dec 2026 15:03:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] sysfs: shared static lock_class_key in
  sysfs_create_priv_bin_file()
- [Low] sysfs: inaccurate kernel-doc for sysfs_priv_bin_ops.read
  parameters
--

commit e2cadfdbf5e0544736da5fa809194829fb1db3c1
Author: Pengfei Zhang <zhangfeionline@gmail.com>

sysfs: add private binary files

This commit adds read-only private binary sysfs files backed by a private
pointer and kobj_type.priv_bin_ops->read() instead of a per-file
struct bin_attribute.

> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 02b98c109bbd1..6cc50b0397815 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c

[ ... ]

> @@ -629,6 +655,78 @@ void sysfs_remove_bin_file(struct kobject *kobj,
>  }
>  EXPORT_SYMBOL_GPL(sysfs_remove_bin_file);

[ ... ]

> +int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
> +			       umode_t mode, size_t size, void *priv)
> +{
> +	static struct lock_class_key key;
> +	struct kernfs_node *kn;
> +	kuid_t uid;
> +	kgid_t gid;
> +
> +	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
> +		    !kobj->ktype->priv_bin_ops))
> +		return -EINVAL;
> +
> +	kobject_get_ownership(kobj, &uid, &gid);
> +	kn =3D __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
> +				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
> +	if (IS_ERR(kn)) {
> +		if (PTR_ERR(kn) =3D=3D -EEXIST)
> +			sysfs_warn_dup(kobj->sd, name);
> +		return PTR_ERR(kn);
> +	}
> +	return 0;
> +}

[Severity: Low]
Will sharing a single static lock_class_key in sysfs_create_priv_bin_file()
cause false lockdep warnings across unrelated callers?

Under CONFIG_DEBUG_LOCK_ALLOC, every private binary file shares this key in
kn->dep_map, which kernfs_get_active() takes for reading around
priv_bin_ops->read() and kernfs_drain() takes for writing on removal.

If one subsystem takes a lock in priv_bin_ops->read() while another removes
an unrelated private binary file under a lock ordered before it, lockdep
will merge their dependency graphs and report a false ABBA deadlock.

A per-callsite static lock_class_key via a macro wrapper or a key in
struct sysfs_priv_bin_ops would keep unrelated callers in separate classes.

[ ... ]

> diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
> index b20ef1c95aa6e..b18918cda1988 100644
> --- a/include/linux/sysfs.h
> +++ b/include/linux/sysfs.h
> @@ -345,6 +345,22 @@ struct bin_attribute {
>   */
>  #define sysfs_bin_attr_init(bin_attr) sysfs_attr_init(&(bin_attr)->attr)
> =20
> +/**
> + * struct sysfs_priv_bin_ops - operations of an object's private binary =
files
> + * @read: read from the file that was created with @priv; called like
> + *	  &bin_attribute.read, with the object in place of the attribute
> + *
> + * A private binary file is a read-only binary file that is described by=
 a
> + * private pointer of its owner instead of a &struct bin_attribute. This=
 is
> + * for objects with so many files that an attribute for each of them is a
> + * burden. All such files of an object are served by its
> + * &kobj_type.priv_bin_ops.
> + */
> +struct sysfs_priv_bin_ops {
> +	ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
> +			loff_t off, size_t count);
> +};

[Severity: Low]
The @read kernel-doc says it is called like &bin_attribute.read "with the
object in place of the attribute", which contradicts the signature.
bin_attribute.read already takes a struct kobject *; here @priv replaces the
bin_attribute and the struct file * parameter is omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145312.7122=
2-1-zhangfeionline@gmail.com?part=3D1
